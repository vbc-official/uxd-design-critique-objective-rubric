#!/usr/bin/env python3
"""Python runner and input validator for uxd-design-critique-objective-rubric."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "300",
  "slug": "uxd-design-critique-objective-rubric",
  "title": "Running Objective, User-Goal-Focused Design Critiques",
  "description": "Facilitates structured, objective design critiques anchored in user goals, design system standards, and measurable UX criteria rather than personal taste.",
  "category": "UI/UX & Design Systems",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Design Artifact & Stage",
      "detail": "Link to exploration, wireframe, or high-fidelity spec, plus current fidelity stage."
    },
    {
      "field": "Problem & User Goal",
      "detail": "Target persona, job-to-be-done, and success metric for this flow."
    },
    {
      "field": "Known Constraints",
      "detail": "Technical, legal, timeline, or design-system constraints."
    },
    {
      "field": "Feedback Requested",
      "detail": "Specific questions the presenter wants answered (e.g., nav clarity vs. visual hierarchy)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Set Context Before Showing Pixels (2-Minute Frame)",
      "actions": [
        "Presenter states: 1) User problem & goal, 2) Fidelity stage & what is out of scope, 3) Specific feedback questions.",
        "Confirm reviewers understand the constraints before evaluating the solution."
      ]
    },
    {
      "stepTitle": "Evaluate Against the 5-Pillar Objective Rubric",
      "actions": [
        "Score/review Pillar 1 (Goal & Flow Clarity): Can the target user complete the primary task with minimal friction?",
        "Score/review Pillars 2-5: Information Hierarchy & Scannability, System & Token Consistency, Edge Cases & Non-Ideal States, Accessibility & Ergonomics."
      ]
    },
    {
      "stepTitle": "Frame Feedback Constructively & Actionably",
      "actions": [
        "Use the Observation -> Impact -> Question/Suggestion format (e.g., 'Because X is below the fold, first-time users may miss Y. Have we tested placing it near Z?').",
        "Tag each note as Blocker (must resolve), Suggestion (consider), or Question (clarify)."
      ]
    },
    {
      "stepTitle": "Separate Exploration from Prescription",
      "actions": [
        "Keep problem identification distinct from live redesigning; avoid hijacking the session to art-direct pixels.",
        "Capture dissenting opinions and open risks as testable hypotheses for 5-user usability testing or A/B tests."
      ]
    },
    {
      "stepTitle": "Summarize Decisions & Next Steps",
      "actions": [
        "Recap agreed changes, unresolved questions needing research/eng input, and owner/timeline before ending.",
        "Log decisions directly in the Figma file or ticket so context is preserved."
      ]
    }
  ],
  "rules": [
    "Feedback Formula: [Observed UI Element] + [User/System Impact] + [Objective Standard/Heuristic] + [Optional Exploration Question].",
    "Stage-Gate Rule: Early wireframe critique = Flow & IA only; Mid-fidelity = Layout, Copy & Edge Cases; High-fidelity = Tokens, Accessibility & Polish.",
    "Opinion Filter: Ban 'I like/don't like' unless immediately followed by a user-goal or heuristic rationale."
  ],
  "pitfalls": [
    "Critiquing button border-radius or icon style during an early wireframe review when the core user flow is still broken.",
    "Turning critique into a hippo-driven (highest-paid person's opinion) redesign session.",
    "Ending a 45-minute review with 20 scattered comments and zero clear decisions on what changes."
  ],
  "checklist": [
    "5-pillar objective design critique rubric (Goal Clarity, Hierarchy, Consistency, Edge Cases, Accessibility).",
    "Presenter pre-critique brief template (Problem, Stage, Constraints, Specific Questions).",
    "Structured feedback log categorizing notes into Blockers, Suggestions, and Testable Hypotheses.",
    "Post-critique decision summary with owners and next validation steps."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
