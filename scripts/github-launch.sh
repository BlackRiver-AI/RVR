#!/usr/bin/env bash
# Prepare and, on explicit confirmation, publish the BlackRiver RVR repository.
#
# Nothing here runs automatically. The script refuses to publish unless it is invoked
# with --publish and the operator types the confirmation phrase. Review it before use.
#
#   ./scripts/github-launch.sh --check          # report what is missing, change nothing
#   ./scripts/github-launch.sh --publish        # create/publish the public repository
#
# Requirements: git, gh (authenticated), admin rights on the BlackRiverAI organisation.

set -euo pipefail

ORG="BlackRiverAI"
REPO="RVR"
SLUG="$ORG/$REPO"
DESCRIPTION="RVR — The lingua franca of the AI era. Open research into a universal, AI-native representation of digital information."
TOPICS="rvr,artificial-intelligence,ai-native,multimodal,information-theory,neural-compression,semantic-representation,file-format,open-standard,human-ai-collaboration,digital-media,blackriver-ai"

MODE="${1:-}"

say() { printf '%s\n' "$*"; }
warn() { printf 'warning: %s\n' "$*" >&2; }

check() {
  say "== Preconditions"
  command -v git >/dev/null || { say "FAIL: git not found"; exit 1; }
  command -v gh  >/dev/null || { say "FAIL: gh not found"; exit 1; }

  if gh auth status >/dev/null 2>&1; then
    say "ok: gh authenticated as $(gh api user --jq .login 2>/dev/null || echo 'unknown')"
  else
    say "FAIL: gh is not authenticated. Run: gh auth login"
    exit 1
  fi

  if gh api "orgs/$ORG" >/dev/null 2>&1; then
    say "ok: organisation $ORG is reachable"
  else
    say "FAIL: cannot read organisation $ORG (no permission, or it does not exist)"
    exit 1
  fi

  if [ -n "$(git status --porcelain)" ]; then
    warn "working tree is not clean; commit before publishing"
  else
    say "ok: working tree clean"
  fi

  say "ok: HEAD is $(git rev-parse --short HEAD)"
  say "ok: internal checks"
  python3 scripts/check-links.py

  if gh repo view "$SLUG" >/dev/null 2>&1; then
    say "note: $SLUG already exists; publish mode will push and update settings, not recreate"
  else
    say "ok: $SLUG does not exist yet"
  fi

  say ""
  say "Remaining manual steps after publishing:"
  say "  1. Confirm the three-license structure is approved (LICENSING.md, G-1)."
  say "  2. Create the pinned welcome discussion (text: docs/welcome.md)."
  say "  3. Enable private vulnerability reporting: Settings > Code security."
  say "  4. Decide the repository visibility (public only after G-1 approval)."
}

publish() {
  check

  say ""
  say "This will PUBLISH https://github.com/$SLUG and push the existing history."
  say "Do not continue unless the founder has approved LICENSING.md (G-1)."
  read -r -p "Type PUBLISH to continue: " confirm
  [ "$confirm" = "PUBLISH" ] || { say "aborted"; exit 1; }

  if ! gh repo view "$SLUG" >/dev/null 2>&1; then
    gh repo create "$SLUG" --public --source=. --remote=origin \
      --description "$DESCRIPTION" --push
  else
    git remote get-url origin >/dev/null 2>&1 || \
      git remote add origin "https://github.com/$SLUG.git"
    git push -u origin HEAD:main
  fi

  say "== Repository metadata"
  gh repo edit "$SLUG" --description "$DESCRIPTION" --add-topic "$TOPICS" || warn "topics could not be set"

  say "== Discussions"
  REPO_ID="$(gh api graphql -f query="query{repository(owner:\"$ORG\",name:\"$REPO\"){id}}" --jq '.data.repository.id')"
  gh api graphql -f query="mutation{updateRepository(input:{repositoryId:\"$REPO_ID\",hasDiscussionsEnabled:true}){repository{hasDiscussionsEnabled}}}" \
    || warn "could not enable Discussions"

  CATEGORY_ID="$(gh api graphql -f query="query{repository(owner:\"$ORG\",name:\"$REPO\"){discussionCategories(first:20){nodes{id,name}}}}" \
    --jq '.data.repository.discussionCategories.nodes[] | select(.name=="General" or .name=="Ideas" or .name=="Announcements") | .id' | head -1)"
  if [ -n "${CATEGORY_ID:-}" ]; then
    BODY="$(tail -n +5 docs/welcome.md)"
    DISCUSSION_ID="$(gh api graphql -f query="mutation(\$repo:ID!,\$cat:ID!,\$title:String!,\$body:String!){createDiscussion(input:{repositoryId:\$repo,categoryId:\$cat,title:\$title,body:\$body}){discussion{id,url}}}" \
      -F repo="$REPO_ID" -F cat="$CATEGORY_ID" -F title="Welcome to BlackRiver RVR" -F body="$BODY" \
      --jq '.data.createDiscussion.discussion.id' 2>/dev/null || true)"
    if [ -n "${DISCUSSION_ID:-}" ]; then
      gh api graphql -f query="mutation{pinDiscussion(input:{discussionId:\"$DISCUSSION_ID\"}){discussion{id}}}" \
        || warn "discussion created but could not be pinned"
      say "ok: pinned welcome discussion created"
    else
      warn "could not create the discussion; post docs/welcome.md manually and pin it"
    fi
  else
    warn "no General/Ideas/Announcements category found; post docs/welcome.md manually"
  fi

  say "== Security features (best effort; org policy may override)"
  gh api --method PUT "/repos/$SLUG/private-vulnerability-reporting" \
    || warn "private vulnerability reporting not enabled"
  gh api --method PUT "/repos/$SLUG/vulnerability-alerts" \
    || warn "Dependabot alerts not enabled"
  gh api --method PATCH "/repos/$SLUG" -f 'security_and_analysis[secret_scanning][status]=enabled' \
    -f 'security_and_analysis[secret_scanning_push_protection][status]=enabled' \
    || warn "secret scanning not enabled (requires admin; not available on all plans)"

  say ""
  say "Published: https://github.com/$SLUG"
  say "Verify visibility, topics, Discussions, and the security settings in the web UI."
}

case "$MODE" in
  --check) check ;;
  --publish) publish ;;
  *)
    say "usage: $0 --check | --publish"
    say "  --check    report preconditions; change nothing"
    say "  --publish  create/publish the public repository (requires confirmation)"
    exit 2
    ;;
esac
