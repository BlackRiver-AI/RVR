#!/usr/bin/env bash
# Prepare and, on explicit confirmation, publish the BlackRiver RVR repository.
#
# Safety rules encoded here:
#   * never force-push, never rewrite history, never create a software release;
#   * never overwrite an existing repository — if it exists, the script stops;
#   * never touch remotes, settings, or organisations other than the one named below;
#   * every destructive or public action requires a typed confirmation;
#   * all checks are read-only and can be run repeatedly.
#
#   ./scripts/github-launch.sh --check     # read-only: report what is missing
#   ./scripts/github-launch.sh --publish   # create the public repository (confirmation required)
#
# Requires: git, gh (authenticated), and admin rights on the BlackRiver-AI organisation.

set -euo pipefail

ORG="BlackRiver-AI"
REPO="RVR"
SLUG="$ORG/$REPO"
DESCRIPTION="RVR — The lingua franca of the AI era. Open research into a universal, AI-native representation of digital information."
TOPICS="rvr,artificial-intelligence,ai-native,multimodal,information-theory,neural-compression,semantic-representation,file-format,open-standard,human-ai-collaboration,digital-media,blackriver-ai"

MODE="${1:-}"

say()  { printf '%s\n' "$*"; }
warn() { printf 'warning: %s\n' "$*" >&2; }
fail() { printf 'FAIL: %s\n' "$*" >&2; exit 1; }

preconditions() {
  say "== Preconditions"

  command -v git >/dev/null || fail "git not found"
  command -v gh  >/dev/null || fail "gh not found. Install the GitHub CLI."

  if ! gh auth status >/dev/null 2>&1; then
    fail "gh is not authenticated. Run: gh auth login --web"
  fi
  LOGIN="$(gh api user --jq .login)"
  say "ok: authenticated as $LOGIN"

  if ! gh api "orgs/$ORG" >/dev/null 2>&1; then
    fail "organisation $ORG is not reachable with these credentials"
  fi
  say "ok: organisation $ORG exists"

  MEMBERSHIP="$(gh api user/memberships/orgs --jq '.[].organization.login' 2>/dev/null || true)"
  if printf '%s\n' "$MEMBERSHIP" | grep -qx "$ORG"; then
    say "ok: $LOGIN is a member of $ORG"
  else
    warn "$LOGIN is not a member of $ORG (membership list: ${MEMBERSHIP:-none})"
    warn "repository creation in the organisation will be refused by GitHub"
  fi

  if git rev-parse --abbrev-ref HEAD | grep -qx main; then
    say "ok: on branch main"
  else
    fail "not on branch main (current: $(git rev-parse --abbrev-ref HEAD))"
  fi

  if [ -n "$(git status --porcelain)" ]; then
    fail "working tree is not clean; commit before publishing"
  fi
  say "ok: working tree clean"

  EXISTING_REMOTE="$(git remote get-url origin 2>/dev/null || true)"
  if [ -n "$EXISTING_REMOTE" ]; then
    warn "remote 'origin' already points to $EXISTING_REMOTE"
    warn "the script will not overwrite it"
  else
    say "ok: no origin remote"
  fi

  say "ok: HEAD is $(git rev-parse --short HEAD) ($(git rev-list --count HEAD) commits)"
  say "ok: repository checks"
  python3 scripts/check-links.py

  if gh repo view "$SLUG" >/dev/null 2>&1; then
    warn "$SLUG already exists — this script will not modify or overwrite it"
  else
    say "ok: $SLUG does not exist yet"
  fi

  say ""
  say "After publishing, verify in the web UI:"
  say "  - visibility is public"
  say "  - topics and description are set"
  say "  - Discussions is enabled and the welcome discussion is pinned"
  say "  - Settings > Code security: private vulnerability reporting, secret scanning"
}

publish() {
  preconditions

  if gh repo view "$SLUG" >/dev/null 2>&1; then
    fail "$SLUG already exists. Refusing to modify an existing repository."
  fi
  [ -z "$(git remote get-url origin 2>/dev/null || true)" ] \
    || fail "remote 'origin' already exists; remove or rename it before publishing"

  say ""
  say "This will create a PUBLIC repository at https://github.com/$SLUG"
  say "and push the existing history (no force, no history rewrite)."
  say "Licensing (G-1) is approved and recorded in LICENSING.md."
  read -r -p "Type the full repository name ($SLUG) to continue: " confirm
  [ "$confirm" = "$SLUG" ] || { say "aborted"; exit 1; }

  gh repo create "$SLUG" --public --source=. --remote=origin \
    --description "$DESCRIPTION" --push

  say "== Metadata"
  gh repo edit "$SLUG" --add-topic "$TOPICS" || warn "topics could not be set"

  say "== Discussions"
  REPO_ID="$(gh api graphql \
    -f query="query{repository(owner:\"$ORG\",name:\"$REPO\"){id}}" \
    --jq '.data.repository.id')"
  gh api graphql \
    -f query="mutation{updateRepository(input:{repositoryId:\"$REPO_ID\",hasDiscussionsEnabled:true}){repository{hasDiscussionsEnabled}}}" \
    || warn "could not enable Discussions"

  CATEGORY_ID="$(gh api graphql \
    -f query="query{repository(owner:\"$ORG\",name:\"$REPO\"){discussionCategories(first:20){nodes{id,name}}}}" \
    --jq '.data.repository.discussionCategories.nodes[]
          | select(.name=="General" or .name=="Ideas" or .name=="Announcements")
          | .id' | head -1)"

  if [ -n "${CATEGORY_ID:-}" ]; then
    BODY="$(tail -n +5 docs/welcome.md)"
    DISCUSSION_ID="$(gh api graphql \
      -f query="mutation(\$repo:ID!,\$cat:ID!,\$title:String!,\$body:String!){createDiscussion(input:{repositoryId:\$repo,categoryId:\$cat,title:\$title,body:\$body}){discussion{id,url}}}" \
      -F repo="$REPO_ID" -F cat="$CATEGORY_ID" \
      -F title="Welcome to BlackRiver RVR" -F body="$BODY" \
      --jq '.data.createDiscussion.discussion.id' 2>/dev/null || true)"
    if [ -n "${DISCUSSION_ID:-}" ]; then
      gh api graphql \
        -f query="mutation{pinDiscussion(input:{discussionId:\"$DISCUSSION_ID\"}){discussion{id}}}" \
        || warn "discussion created but could not be pinned"
      say "ok: pinned welcome discussion created"
    else
      warn "could not create the discussion; post docs/welcome.md manually and pin it"
    fi
  else
    warn "no General/Ideas/Announcements category found; post docs/welcome.md manually"
  fi

  say "== Security features (best effort; organisation policy may override)"
  gh api --method PUT "/repos/$SLUG/private-vulnerability-reporting" \
    || warn "private vulnerability reporting not enabled"
  gh api --method PUT "/repos/$SLUG/vulnerability-alerts" \
    || warn "Dependabot alerts not enabled"
  gh api --method PATCH "/repos/$SLUG" \
    -f 'security_and_analysis[secret_scanning][status]=enabled' \
    -f 'security_and_analysis[secret_scanning_push_protection][status]=enabled' \
    || warn "secret scanning not enabled (requires admin; not available on all plans)"

  say "== Unauthenticated visibility check"
  CODE="$(curl -s -o /dev/null -w '%{http_code}' "https://api.github.com/repos/$SLUG")"
  if [ "$CODE" = "200" ]; then
    say "ok: public (anonymous API request returned 200)"
  else
    warn "anonymous request returned $CODE — the repository may not be public yet"
  fi

  say ""
  say "Published: https://github.com/$SLUG"
}

case "$MODE" in
  --check)   preconditions ;;
  --publish) publish ;;
  *)
    say "usage: $0 --check | --publish"
    say "  --check    report preconditions; change nothing"
    say "  --publish  create the public repository (requires typed confirmation)"
    exit 2
    ;;
esac
