#!/usr/bin/env python3
"""Check internal links, image references, and heading anchors across the repository.

Usage:
    python3 scripts/check-links.py [root]

Exit status is non-zero when any broken internal link is found. External URLs are
not fetched: network checks are deliberately excluded so that the check is
deterministic and offline.
"""

from __future__ import annotations

import os
import re
import sys
from urllib.parse import unquote

SKIP_DIRS = {".git", ".github/workflows", "node_modules", "__pycache__"}

FENCE_RE = re.compile(r"```.*?```", re.DOTALL)
COMMENT_RE = re.compile(r"<!--.*?-->", re.DOTALL)
LINK_RE = re.compile(r"\[(?:[^\]\\]|\\.)*\]\(\s*<?([^)\s>]+)>?(?:\s+\"[^\"]*\")?\s*\)")
HTML_ATTR_RE = re.compile(r"""<(?:img|source|a)\b[^>]*?(?:src|srcset|href)\s*=\s*["']([^"']+)["']""", re.IGNORECASE)
HEADING_RE = re.compile(r"^(#{1,6})\s+(.*?)\s*$", re.MULTILINE)
INLINE_CODE_RE = re.compile(r"`[^`\n]*`")
ESCAPED_RE = re.compile(r"\\([\\`*_{}\[\]()#+\-.!|>])")


def slugify(text: str) -> str:
    """Approximate GitHub's heading anchor algorithm."""
    text = ESCAPED_RE.sub(r"\1", text)
    text = INLINE_CODE_RE.sub(lambda m: m.group(0).strip("`"), text)
    text = re.sub(r"!?\[([^\]]*)\]\([^)]*\)", r"\1", text)  # links -> text
    text = re.sub(r"[*_~]{1,3}", "", text)  # emphasis markers
    text = text.strip().lower()
    out = []
    for ch in text:
        if ch.isalnum() or ch in " -_":
            out.append(ch)
    return "".join(out).replace(" ", "-")


def headings(path: str) -> set[str]:
    try:
        with open(path, encoding="utf-8") as fh:
            body = fh.read()
    except OSError:
        return set()
    body = FENCE_RE.sub("", body)
    slugs: set[str] = set()
    for _, title in HEADING_RE.findall(body):
        slugs.add(slugify(title))
    return slugs


def iter_markdown(root: str):
    for dirpath, dirnames, filenames in os.walk(root):
        rel_dir = os.path.relpath(dirpath, root)
        if any(part in SKIP_DIRS for part in rel_dir.split(os.sep)) or rel_dir in SKIP_DIRS:
            continue
        dirnames[:] = [d for d in dirnames if d not in SKIP_DIRS]
        for name in sorted(filenames):
            if name.endswith(".md"):
                yield os.path.join(dirpath, name)


def targets(body: str):
    body = FENCE_RE.sub("", body)
    body = COMMENT_RE.sub("", body)
    for m in LINK_RE.finditer(body):
        yield m.group(1).strip()
    for m in HTML_ATTR_RE.finditer(body):
        value = m.group(1).strip()
        for part in value.split(","):
            candidate = part.strip().split(" ")[0]
            if candidate:
                yield candidate


def is_local(target: str) -> bool:
    if not target:
        return False
    lowered = target.lower()
    if lowered.startswith(("http://", "https://", "mailto:", "tel:", "//", "data:")):
        return False
    return True


def main() -> int:
    root = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 else ".")
    errors: list[str] = []
    warnings: list[str] = []
    anchor_cache: dict[str, set[str]] = {}
    checked = 0

    for path in iter_markdown(root):
        rel = os.path.relpath(path, root)
        with open(path, encoding="utf-8") as fh:
            body = fh.read()
        for target in targets(body):
            if not is_local(target):
                continue
            checked += 1
            target = target.strip("<>")
            file_part, _, anchor = target.partition("#")
            file_part = unquote(file_part)
            anchor = unquote(anchor)

            if file_part:
                resolved = os.path.normpath(os.path.join(os.path.dirname(path), file_part))
            else:
                resolved = path

            if not os.path.exists(resolved):
                errors.append(f"{rel}: missing target '{target}'")
                continue

            if not anchor or not resolved.endswith(".md"):
                continue

            if resolved not in anchor_cache:
                anchor_cache[resolved] = headings(resolved)
            if slugify(anchor) not in anchor_cache[resolved]:
                errors.append(
                    f"{rel}: anchor '#{anchor}' not found in {os.path.relpath(resolved, root)}"
                )

    for warning in warnings:
        print(f"warning: {warning}")
    for error in errors:
        print(f"error: {error}")
    print(f"checked {checked} internal references in {len(anchor_cache)} files")
    if errors:
        print(f"FAILED: {len(errors)} broken reference(s)")
        return 1
    print("OK: all internal references resolve")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
