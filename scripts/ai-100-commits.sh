#!/usr/bin/env bash
set -euo pipefail

TARGET_COMMITS=100
START_MARKER="# >>> AI-100-COMMITS-START"
END_MARKER="# <<< AI-100-COMMITS-END"
TEMP_DIR=".ai-100-temp-files"
EXECUTE=0
STRICT_100=1

usage() {
  cat <<'EOF'
Usage:
  bash scripts/ai-100-commits.sh --dry-run
  bash scripts/ai-100-commits.sh --execute
  bash scripts/ai-100-commits.sh --execute --allow-less-than-100

What it does:
1) Collects all files under src/views plus all added/untracked files.
2) Appends them to a temporary .gitignore block.
3) For each target path, removes one ignore line, stages that file, and commits both file + .gitignore together.
4) Removes block markers in a final cleanup commit.
5) By default it enforces exactly 100 commits. Use --allow-less-than-100 to skip that check.
6) Commit messages are generated from rotating "AI-style" templates.
EOF
}

for arg in "$@"; do
  case "$arg" in
    --execute) EXECUTE=1 ;;
    --dry-run) EXECUTE=0 ;;
    --allow-less-than-100) STRICT_100=0 ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $arg"
      usage
      exit 1
      ;;
  esac
done

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Error: this must be run inside a git repository."
  exit 1
fi

REPO_ROOT="$(git rev-parse --show-toplevel)"
cd "$REPO_ROOT"

if ! git config user.email >/dev/null || ! git config user.name >/dev/null; then
  echo "Error: git user.name/user.email are not configured."
  exit 1
fi

if grep -qF "$START_MARKER" .gitignore 2>/dev/null; then
  echo "Error: .gitignore already has a previous AI-100 block. Clean it first."
  exit 1
fi

if ! git diff --quiet -- .gitignore || ! git diff --cached --quiet -- .gitignore; then
  echo "Error: .gitignore has pending changes. Commit/stash it first."
  exit 1
fi

declare -a required_paths=()
declare -a entries=()
declare -a padding_paths=()
declare -A seen=()

while IFS= read -r path; do
  [[ -z "$path" ]] && continue
  if [[ -z "${seen[$path]+x}" ]]; then
    seen[$path]=1
    required_paths+=("$path")
  fi
done < <(find src/views -type f | LC_ALL=C sort)

while IFS= read -r line; do
  status="${line:0:2}"
  path="${line:3}"

  # Handle rename lines: old -> new (we keep destination)
  if [[ "$path" == *" -> "* ]]; then
    path="${path##* -> }"
  fi

  # Strip optional surrounding quotes from porcelain output.
  path="${path#\"}"
  path="${path%\"}"

  if [[ "$status" == "??" || "$status" == A* || "$status" == *A ]]; then
    [[ "$path" == ".gitignore" ]] && continue
    [[ -z "$path" ]] && continue
    if [[ -z "${seen[$path]+x}" ]]; then
      seen[$path]=1
      required_paths+=("$path")
    fi
  fi
done < <(git status --porcelain)

for p in "${required_paths[@]}"; do
  entries+=("$p")
done

target_entries=$(( TARGET_COMMITS - 1 ))

if (( STRICT_100 == 1 && ${#entries[@]} > target_entries )); then
  echo "Error: there are ${#entries[@]} target paths, but strict mode needs at most $target_entries."
  echo "Use --allow-less-than-100 to run without enforcing 100 commits."
  exit 1
fi

if (( STRICT_100 == 1 && ${#entries[@]} < target_entries )); then
  padding_needed=$(( target_entries - ${#entries[@]} ))
  for ((i = 1; i <= padding_needed; i++)); do
    pad_path="$TEMP_DIR/entry-$(printf '%03d' "$i").txt"
    padding_paths+=("$pad_path")
    entries+=("$pad_path")
  done
fi

required_commits=$(( ${#entries[@]} + 1 ))

if (( STRICT_100 == 1 && required_commits != TARGET_COMMITS )); then
  echo "Error: this run would create $required_commits commits, not exactly $TARGET_COMMITS."
  echo "Use --allow-less-than-100 to run anyway, or adjust target paths."
  exit 1
fi

adj=(smart clean crisp focused thoughtful steady practical elegant)
obj=(cleanup pass refactor step improvement touch update tweak iteration)
verb=(curates refines polishes adjusts streamlines improves harmonizes tidies)

ai_message() {
  local index="$1"
  local phase="$2"
  local target="$3"
  local a="${adj[$((index % ${#adj[@]}))]}"
  local o="${obj[$((index % ${#obj[@]}))]}"
  local v="${verb[$((index % ${#verb[@]}))]}"
  echo "chore(ai): $phase $target [${index}/${TARGET_COMMITS}] - $a $o that $v history"
}

if (( EXECUTE == 0 )); then
  echo "[DRY RUN] Repo: $REPO_ROOT"
  echo "[DRY RUN] Required entries: ${#required_paths[@]}"
  echo "[DRY RUN] Total entries to unignore+commit: ${#entries[@]}"
  echo "[DRY RUN] Temp padding files: ${#padding_paths[@]}"
  if (( STRICT_100 == 1 )); then
    echo "[DRY RUN] Planned commits: $TARGET_COMMITS (strict)"
  else
    echo "[DRY RUN] Planned commits: $required_commits"
  fi
  echo "[DRY RUN] First 10 required entries:"
  for e in "${required_paths[@]:0:10}"; do
    echo "  - $e"
  done
  exit 0
fi

tmp_file=".gitignore.ai100.tmp"
commit_idx=0

cleanup_tmp() {
  rm -f "$tmp_file"
}
trap cleanup_tmp EXIT

if (( ${#padding_paths[@]} > 0 )); then
  mkdir -p "$TEMP_DIR"
  for p in "${padding_paths[@]}"; do
    printf "Temporary file for generated commit: %s\n" "$p" > "$p"
  done
fi

# Prepare marker block and entries (not committed yet).
{
  cat .gitignore
  echo
  echo "$START_MARKER"
  for e in "${entries[@]}"; do
    echo "$e"
  done
  echo "$END_MARKER"
} > "$tmp_file"
mv "$tmp_file" .gitignore

# One commit per target file: unignore + stage file + commit.
for e in "${entries[@]}"; do
  awk -v target="$e" '
    BEGIN { removed = 0 }
    {
      if (!removed && $0 == target) {
        removed = 1
        next
      }
      print
    }
  ' .gitignore > "$tmp_file"
  mv "$tmp_file" .gitignore

  commit_idx=$((commit_idx + 1))
  if [[ -f "$e" ]]; then
    git add -f "$e"
  else
    echo "Warning: file not found, committing only .gitignore update for: $e"
  fi
  git add .gitignore
  git commit -m "$(ai_message "$commit_idx" "unignore and commit" "$e")"
done

# Final commit: remove markers and optional trailing blank line created by the block.
awk -v start="$START_MARKER" -v end="$END_MARKER" '
  $0 == start || $0 == end { next }
  { print }
' .gitignore > "$tmp_file"
mv "$tmp_file" .gitignore

if (( ${#padding_paths[@]} > 0 )); then
  for p in "${padding_paths[@]}"; do
    rm -f "$p"
  done
  rmdir "$TEMP_DIR" 2>/dev/null || true
fi

# Trim trailing blank lines to keep .gitignore clean.
perl -0pi -e 's/\n+\z/\n/s' .gitignore

commit_idx=$((commit_idx + 1))
git add .gitignore
if (( ${#padding_paths[@]} > 0 )); then
  git add -A "$TEMP_DIR" 2>/dev/null || true
fi
git commit -m "$(ai_message "$commit_idx" "remove ignore markers" "cleanup")"

echo "Done: created $commit_idx commits."

