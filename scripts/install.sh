#!/usr/bin/env bash
# Install skills from shoppinh/my-skills-101 via the Skills CLI.
#
# Categories (from skills.sh.json):
#   engineering-flow | engineering   — idea → ship workflow
#   productivity                     — handoffs, UI, shipping, meta
#   azure-microsoft | azure          — Azure + Microsoft Foundry
#
# Usage:
#   ./scripts/install.sh                              # interactive category picker
#   SKILLS=all ./scripts/install.sh                   # everything
#   SKILLS=engineering-flow ./scripts/install.sh      # one category
#   SKILLS=engineering-flow,productivity ./scripts/install.sh
#   SKILLS=work-summary,find-skills ./scripts/install.sh  # individual skills
set -euo pipefail

SOURCE="shoppinh/my-skills-101"
SCOPE="${SCOPE:-global}"
if [[ -n "${ANTIGRAVITY_AGENT-}" || -n "${ANTIGRAVITY_LS_ADDRESS-}" || -n "${ANTIGRAVITY_PROJECT_ID-}" ]]; then
  AGENT="${AGENT:-antigravity}"
else
  AGENT="${AGENT:-cursor}"
fi
SKILLS="${SKILLS-}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUNDLES_JS="$SCRIPT_DIR/lib/bundles.mjs"
RESOLVED_SKILL_ARGS=()

die() {
  echo "error: $*" >&2
  exit 1
}

require_node() {
  command -v node >/dev/null 2>&1 || die "node is required (install Node.js or use npx)"
}

list_categories() {
  require_node
  node "$BUNDLES_JS" list
}

resolve_category_skills() {
  require_node
  node "$BUNDLES_JS" skills "$@"
}

pick_categories_interactive() {
  require_node
  local ids=()
  local line
  while IFS= read -r line; do
    ids+=("$line")
  done < <(node "$BUNDLES_JS" ids)

  echo "Select skill categories to install (comma-separated numbers, or 'a' for all):"
  echo
  local i=1
  local id title count
  for id in "${ids[@]}"; do
    title="$(node "$BUNDLES_JS" list | awk -F'\t' -v id="$id" '$1 == id { print $2 }')"
    count="$(node "$BUNDLES_JS" list | awk -F'\t' -v id="$id" '$1 == id { print $3 }')"
    echo "  $i) $title ($count)"
    ((i++)) || true
  done
  echo "  a) All categories"
  echo
  read -r -p "Choice: " choice

  if [[ "$choice" == "a" || "$choice" == "A" || "$choice" == "all" ]]; then
    SKILLS="all"
    return
  fi

  local selected=()
  IFS=',' read -r -a picks <<<"$choice"
  for pick in "${picks[@]}"; do
    pick="${pick#"${pick%%[![:space:]]*}"}"
    pick="${pick%"${pick##*[![:space:]]}"}"
    [[ -z "$pick" ]] && continue
    if [[ "$pick" =~ ^[0-9]+$ ]]; then
      local idx=$((pick - 1))
      if (( idx < 0 || idx >= ${#ids[@]} )); then
        die "invalid selection: $pick"
      fi
      selected+=("${ids[$idx]}")
    else
      selected+=("$pick")
    fi
  done

  ((${#selected[@]} > 0)) || die "no categories selected"
  SKILLS="$(IFS=,; echo "${selected[*]}")"
}

build_skill_args() {
  local selection="${1:-}"
  RESOLVED_SKILL_ARGS=()

  if [[ -z "$selection" ]]; then
    if [[ -t 0 ]]; then
      pick_categories_interactive
      selection="$SKILLS"
    else
      die "set SKILLS (category id, comma list, or all) for non-interactive install"
    fi
  fi

  if [[ "$selection" == "all" ]]; then
    RESOLVED_SKILL_ARGS=(--all)
    return
  fi

  local -a tokens=()
  IFS=',' read -r -a tokens <<<"$selection"

  local -a direct_skills=()
  local token resolved_skills skill

  for token in "${tokens[@]}"; do
    token="${token#"${token%%[![:space:]]*}"}"
    token="${token%"${token##*[![:space:]]}"}"
    [[ -z "$token" ]] && continue

    if resolved_skills="$(resolve_category_skills "$token" 2>/dev/null)"; then
      while IFS= read -r skill; do
        [[ -n "$skill" ]] && direct_skills+=("$skill")
      done <<<"$resolved_skills"
    else
      direct_skills+=("$token")
    fi
  done

  ((${#direct_skills[@]} > 0)) || die "no skills resolved from: $selection"

  for skill in "${direct_skills[@]}"; do
    RESOLVED_SKILL_ARGS+=(--skill "$skill")
  done
}

args=(add "$SOURCE" -a "$AGENT" -y)

if [[ "$SCOPE" == "global" ]]; then
  args+=(-g)
elif [[ "$SCOPE" != "project" ]]; then
  die "SCOPE must be 'global' or 'project' (got: $SCOPE)"
fi

build_skill_args "$SKILLS"
args+=("${RESOLVED_SKILL_ARGS[@]}")

echo "Running: npx skills ${args[*]}"
if ! CI=1 npx skills "${args[@]}" </dev/null; then
  die "skills installation failed"
fi

if [[ "$AGENT" == "antigravity" ]]; then
  echo "Ensuring skills are copied to the correct directories for Antigravity..."
  
  targets=()
  if [[ "$SCOPE" == "global" ]]; then
    targets=(
      "$HOME/.gemini/antigravity/skills"
      "$HOME/.gemini/antigravity-cli/skills"
      "$HOME/.gemini/config/skills"
    )
  else
    targets=(
      ".agents/skills"
    )
  fi

  src_base=""
  if [[ "$SCOPE" == "global" ]]; then
    src_base="$HOME/.agents/skills"
  else
    src_base=".agents/skills"
  fi

  if [[ -d "$src_base" ]]; then
    for skill_dir in "$SCRIPT_DIR/../"*/; do
      if [[ -f "$skill_dir/SKILL.md" ]]; then
        skill_name=$(basename "$skill_dir")
        src="$src_base/$skill_name"
        if [[ -d "$src" ]]; then
          for dest in "${targets[@]}"; do
            abs_src=$(cd "$src" && pwd)
            abs_dest_parent=$(mkdir -p "$dest" && cd "$dest" && pwd)
            if [[ "$abs_src" == "$abs_dest_parent/$skill_name" ]]; then
              continue
            fi
            echo "  Copying $skill_name to $dest/$skill_name"
            rm -rf "$dest/$skill_name"
            cp -R "$src" "$dest/"
          done
        fi
      fi
    done
  fi
fi

echo "Install completed successfully."
exit 0
