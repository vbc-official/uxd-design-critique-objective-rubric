#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="300"
SKILL_SLUG="uxd-design-critique-objective-rubric"
REPO_URL="https://github.com/vbc-official/uxd-design-critique-objective-rubric.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Design Artifact & Stage" "Link to exploration, wireframe, or high-fidelity spec, plus current fidelity stage."
  printf '  - %s: %s\n' "Problem & User Goal" "Target persona, job-to-be-done, and success metric for this flow."
  printf '  - %s: %s\n' "Known Constraints" "Technical, legal, timeline, or design-system constraints."
  printf '  - %s: %s\n' "Feedback Requested" "Specific questions the presenter wants answered (e.g., nav clarity vs. visual hierarchy)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] 5-pillar objective design critique rubric (Goal Clarity, Hierarchy, Consistency, Edge Cases, Accessibility)."
  printf '%s\n' "2. [ ] Presenter pre-critique brief template (Problem, Stage, Constraints, Specific Questions)."
  printf '%s\n' "3. [ ] Structured feedback log categorizing notes into Blockers, Suggestions, and Testable Hypotheses."
  printf '%s\n' "4. [ ] Post-critique decision summary with owners and next validation steps."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
