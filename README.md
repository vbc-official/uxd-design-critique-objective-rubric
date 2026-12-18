# Running Objective, User-Goal-Focused Design Critiques (Tổ chức buổi phản biện thiết kế (Design Critique) khách quan theo mục tiêu người dùng)

> **Category / Danh mục:** UI/UX & Design Systems | **Repository:** `vbc-official/uxd-design-critique-objective-rubric` | **License:** MIT

- **EN:** Facilitates structured, objective design critiques anchored in user goals, design system standards, and measurable UX criteria rather than personal taste.
- **VI:** **Tổ chức buổi phản biện thiết kế (Design Critique) khách quan theo mục tiêu người dùng** - Điều phối các buổi Design Critique có cấu trúc và khách quan, neo vào mục tiêu người dùng, chuẩn mực hệ thống thiết kế và tiêu chí UX đo được thay vì cảm tính cá nhân.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Running Objective, User-Goal-Focused Design Critiques** (**Tổ chức buổi phản biện thiết kế (Design Critique) khách quan theo mục tiêu người dùng**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Running weekly design critiques or async Figma reviews across product, design, and engineering.
- Resolving subjective 'I like/dislike this color' debates by refocusing on user tasks and constraints.
- Reviewing early wireframes vs. near-final UI polish with stage-appropriate feedback.

**Sample Prompts (EN / VI):**
- *"Use `uxd-design-critique-objective-rubric` to execute Running Objective, User-Goal-Focused Design Critiques for my current project."*
- *"Áp dụng skill `uxd-design-critique-objective-rubric` (Tổ chức buổi phản biện thiết kế (Design Critique) khách quan theo mục tiêu người dùng) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Running Objective, User-Goal-Focused Design Critiques."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Separate feedback by fidelity stage: critique information architecture and flow during wireframes, not pixel polish; critique edge cases and states before handoff.
- Anchor every critique point to a user goal, usability heuristic, accessibility rule, or business metric - never personal preference.
- Critique the work, not the designer; ask clarifying questions before prescribing solutions.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Design Artifact & Stage** | Link to exploration, wireframe, or high-fidelity spec, plus current fidelity stage. |
| **Problem & User Goal** | Target persona, job-to-be-done, and success metric for this flow. |
| **Known Constraints** | Technical, legal, timeline, or design-system constraints. |
| **Feedback Requested** | Specific questions the presenter wants answered (e.g., nav clarity vs. visual hierarchy). |

**Sample JSON Payload (`input.json`):**
```json
{
  "Design Artifact & Stage": "<Link to exploration, wireframe, or high-fidelity>",
  "Problem & User Goal": "<Target persona, job-to-be-done, and success metr>",
  "Known Constraints": "<Technical, legal, timeline, or design-system con>",
  "Feedback Requested": "<Specific questions the presenter wants answered >"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Set Context Before Showing Pixels (2-Minute Frame)
  - Presenter states: 1) User problem & goal, 2) Fidelity stage & what is out of scope, 3) Specific feedback questions.
  - Confirm reviewers understand the constraints before evaluating the solution.

### Step 2: Evaluate Against the 5-Pillar Objective Rubric
  - Score/review Pillar 1 (Goal & Flow Clarity): Can the target user complete the primary task with minimal friction?
  - Score/review Pillars 2-5: Information Hierarchy & Scannability, System & Token Consistency, Edge Cases & Non-Ideal States, Accessibility & Ergonomics.

### Step 3: Frame Feedback Constructively & Actionably
  - Use the Observation -> Impact -> Question/Suggestion format (e.g., 'Because X is below the fold, first-time users may miss Y. Have we tested placing it near Z?').
  - Tag each note as Blocker (must resolve), Suggestion (consider), or Question (clarify).

### Step 4: Separate Exploration from Prescription
  - Keep problem identification distinct from live redesigning; avoid hijacking the session to art-direct pixels.
  - Capture dissenting opinions and open risks as testable hypotheses for 5-user usability testing or A/B tests.

### Step 5: Summarize Decisions & Next Steps
  - Recap agreed changes, unresolved questions needing research/eng input, and owner/timeline before ending.
  - Log decisions directly in the Figma file or ticket so context is preserved.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Feedback Formula: [Observed UI Element] + [User/System Impact] + [Objective Standard/Heuristic] + [Optional Exploration Question].
- Stage-Gate Rule: Early wireframe critique = Flow & IA only; Mid-fidelity = Layout, Copy & Edge Cases; High-fidelity = Tokens, Accessibility & Polish.
- Opinion Filter: Ban 'I like/don't like' unless immediately followed by a user-goal or heuristic rationale.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Critiquing button border-radius or icon style during an early wireframe review when the core user flow is still broken.
- [!] Turning critique into a hippo-driven (highest-paid person's opinion) redesign session.
- [!] Ending a 45-minute review with 20 scattered comments and zero clear decisions on what changes.

### Verification Checklist
- [ ] 5-pillar objective design critique rubric (Goal Clarity, Hierarchy, Consistency, Edge Cases, Accessibility).
- [ ] Presenter pre-critique brief template (Problem, Stage, Constraints, Specific Questions).
- [ ] Structured feedback log categorizing notes into Blockers, Suggestions, and Testable Hypotheses.
- [ ] Post-critique decision summary with owners and next validation steps.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/uxd-design-critique-objective-rubric.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\uxd-design-critique-objective-rubric` (Windows) or `~/.gemini/config/plugins/uxd-design-critique-objective-rubric` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/uxd-design-critique-objective-rubric/` into `.agents/skills/uxd-design-critique-objective-rubric` or `.claude/skills/uxd-design-critique-objective-rubric`.

### Repository Layout / Cấu trúc tệp
```text
uxd-design-critique-objective-rubric/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/uxd-design-critique-objective-rubric/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
