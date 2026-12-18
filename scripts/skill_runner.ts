import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
