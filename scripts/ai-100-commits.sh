#!/usr/bin/env bash
set -euo pipefail

TARGET_COMMITS=100
START_MARKER="# >>> AI-100-COMMITS-START"
END_MARKER="# <<< AI-100-COMMITS-END"
EXECUTE=0

usage() {
  cat <<'EOF'
Usage:
  bash scripts/ai-100-commits.sh --dry-run
  bash scripts/ai-100-commits.sh --execute

What it does:
1) Collects all files under src/views plus all added/untracked files.
2) Appends them to a temporary .gitignore block.
3) Creates exactly 100 commits:
   - 1 commit: add temporary block
   - N commits: remove one ignore line per commit
   - 1 commit: remove block markers
4) Commit messages are generated from rotating "AI-style" templates.
EOF
}

for arg in "$@"; do
  case "$arg" in
    --execute) EXECUTE=1 ;;
    --dry-run) EXECUTE=0 ;;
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

base_commits=$(( ${#entries[@]} + 2 ))
if (( base_commits > TARGET_COMMITS )); then
  echo "Error: need $base_commits commits to remove all required entries, which is more than $TARGET_COMMITS."
  echo "Reduce required paths or increase target."
  exit 1
fi

padding_needed=$(( TARGET_COMMITS - base_commits ))
for ((i = 1; i <= padding_needed; i++)); do
  entries+=(".ai-temp-ignore/entry-$(printf '%03d' "$i")")
done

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
  echo "[DRY RUN] Padding entries: $padding_needed"
  echo "[DRY RUN] Total entries to remove one-by-one: ${#entries[@]}"
  echo "[DRY RUN] Planned commits: $TARGET_COMMITS"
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

# Commit 1: add marker block and all entries.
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

commit_idx=$((commit_idx + 1))
git add .gitignore
git commit --only .gitignore -m "$(ai_message "$commit_idx" "add ignore batch" "views+added-files")"

# Commits 2..99: remove one entry per commit.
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
  git add .gitignore
  git commit --only .gitignore -m "$(ai_message "$commit_idx" "remove ignore line" "$e")"
done

# Final commit: remove markers and optional trailing blank line created by the block.
awk -v start="$START_MARKER" -v end="$END_MARKER" '
  $0 == start || $0 == end { next }
  { print }
' .gitignore > "$tmp_file"
mv "$tmp_file" .gitignore

# Trim trailing blank lines to keep .gitignore clean.
perl -0pi -e 's/\n+\z/\n/s' .gitignore

commit_idx=$((commit_idx + 1))
git add .gitignore
git commit --only .gitignore -m "$(ai_message "$commit_idx" "remove ignore markers" "cleanup")"

echo "Done: created $commit_idx commits."

