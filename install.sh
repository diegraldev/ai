#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGY_SKILLS_DIR="$HOME/.gemini/config/skills"
OPENCODE_SKILLS_DIR="$HOME/.config/opencode/skills"
DSH_SKILLS_DIR="$HOME/.dsh/skills"
OPENCODE_ARCHIVE_DIR="$HOME/.config/opencode/skills-archive"
LEGACY_AGENTS_SKILLS_DIR="$HOME/.agents/skills"

AGY_SKILLS=(ci debug review landing deploy report)
EXECUTOR_SKILLS=(ci debug tdd landing deploy report ardia screenfast)
ARCHIVE_LOCAL_SKILLS=(cua-driver arp-test mooc-ingles)

mkdir -p "$AGY_SKILLS_DIR" "$OPENCODE_SKILLS_DIR" "$DSH_SKILLS_DIR" "$OPENCODE_ARCHIVE_DIR"

echo "==> Archiving retired/local-only OpenCode skills (if present)..."
for skill in "${ARCHIVE_LOCAL_SKILLS[@]}"; do
  src="$OPENCODE_SKILLS_DIR/$skill"
  dst="$OPENCODE_ARCHIVE_DIR/$skill"
  if [ -e "$src" ] && [ ! -L "$src" ]; then
    rm -rf "$dst"
    mv "$src" "$dst"
    echo "  archived: $skill -> $dst"
  elif [ -L "$src" ]; then
    rm -f "$src"
    echo "  removed symlink: $src"
  fi
done

echo "==> Cleaning legacy duplicates in $LEGACY_AGENTS_SKILLS_DIR..."
for dup in ardia cua-driver; do
  if [ -e "$LEGACY_AGENTS_SKILLS_DIR/$dup" ] || [ -L "$LEGACY_AGENTS_SKILLS_DIR/$dup" ]; then
    rm -rf "$LEGACY_AGENTS_SKILLS_DIR/$dup"
    echo "  removed duplicate: $LEGACY_AGENTS_SKILLS_DIR/$dup"
  fi
done

sync_skills() {
  local target_dir="$1"
  shift
  local desired=("$@")

  # Remove stale symlinks pointing into this repo that are no longer desired
  for entry in "$target_dir"/*; do
    [ -e "$entry" ] || [ -L "$entry" ] || continue
    local name
    name="$(basename "$entry")"
    local keep=0
    for d in "${desired[@]}"; do
      if [ "$d" = "$name" ]; then
        keep=1
        break
      fi
    done
    if [ "$keep" -eq 0 ] && [ -L "$entry" ]; then
      rm -f "$entry"
      echo "  unlinked stale: $entry"
    fi
  done

  # Link desired skills
  for skill in "${desired[@]}"; do
    local src="$REPO_DIR/skills/$skill"
    local dst="$target_dir/$skill"
    if [ ! -d "$src" ]; then
      echo "  WARNING: missing source skill $src" >&2
      continue
    fi
    # Replace real dir or old symlink cleanly
    if [ -L "$dst" ] || [ -e "$dst" ]; then
      rm -rf "$dst"
    fi
    ln -s "$src" "$dst"
    echo "  linked: $dst -> $src"
  done
}

echo "==> Syncing AGY (Orchestrator) skills..."
sync_skills "$AGY_SKILLS_DIR" "${AGY_SKILLS[@]}"

echo "==> Syncing OpenCode (Executor) skills..."
sync_skills "$OPENCODE_SKILLS_DIR" "${EXECUTOR_SKILLS[@]}"

echo "==> Syncing DeepSeek Harness / dsh (Executor) skills..."
sync_skills "$DSH_SKILLS_DIR" "${EXECUTOR_SKILLS[@]}"

echo "==> Linking repo-local GEMINI.md -> AGENTS.md..."
ln -sfn "AGENTS.md" "$REPO_DIR/GEMINI.md"

echo "==> Linking global AGY rules (~/.gemini/config/GEMINI.md)..."
mkdir -p "$HOME/.gemini/config"
ln -sfn "$REPO_DIR/rules/global-GEMINI.md" "$HOME/.gemini/config/GEMINI.md"

echo "==> Linking global OpenCode rules (~/.config/opencode/AGENTS.md)..."
mkdir -p "$HOME/.config/opencode"
ln -sfn "$REPO_DIR/rules/global-AGENTS.md" "$HOME/.config/opencode/AGENTS.md"

echo "==> Linking global DeepSeek Harness rules (~/.dsh/AGENTS.md)..."
mkdir -p "$HOME/.dsh"
ln -sfn "$REPO_DIR/rules/global-AGENTS.md" "$HOME/.dsh/AGENTS.md"

echo ""
echo "Done!"
echo "  AGY skills:      $(ls "$AGY_SKILLS_DIR" | tr '\n' ' ')"
echo "  OpenCode skills: $(ls "$OPENCODE_SKILLS_DIR" | tr '\n' ' ')"
echo "  DSH skills:      $(ls "$DSH_SKILLS_DIR" | tr '\n' ' ')"
echo "  Archived local:  $(ls "$OPENCODE_ARCHIVE_DIR" 2>/dev/null | tr '\n' ' ')"
