---
name: uxd-design-critique-objective-rubric
description: >-
  Use when: Running weekly design critiques or async Figma reviews across product, design, and engineering. Facilitates structured, objective design critiques anchored in user goals, design system standards, and measurable UX criteria rather than personal taste. Produces: 5-pillar objective design critique rubric (Goal Clarity, Hierarchy, Consistency, Edge Cases, Accessibility). | Kích hoạt khi cần: Tổ chức buổi phản biện thiết kế (Design Critique) khách quan theo mục tiêu người dùng - Điều phối các buổi Design Critique có cấu trúc và khách quan, neo vào mục tiêu người dùng, chuẩn mực hệ thống thiết kế và tiêu chí UX đo được thay vì cảm tính cá nhân..
---

# Running Objective, User-Goal-Focused Design Critiques (Tổ chức buổi phản biện thiết kế (Design Critique) khách quan theo mục tiêu người dùng)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** UI/UX & Design Systems | **Repository:** `vbc-official/uxd-design-critique-objective-rubric`
> **VI Summary:** Điều phối các buổi Design Critique có cấu trúc và khách quan, neo vào mục tiêu người dùng, chuẩn mực hệ thống thiết kế và tiêu chí UX đo được thay vì cảm tính cá nhân.

## 1. When to Use / Khi nào kích hoạt
- Running weekly design critiques or async Figma reviews across product, design, and engineering.
- Resolving subjective 'I like/dislike this color' debates by refocusing on user tasks and constraints.
- Reviewing early wireframes vs. near-final UI polish with stage-appropriate feedback.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Separate feedback by fidelity stage: critique information architecture and flow during wireframes, not pixel polish; critique edge cases and states before handoff.
- Anchor every critique point to a user goal, usability heuristic, accessibility rule, or business metric - never personal preference.
- Critique the work, not the designer; ask clarifying questions before prescribing solutions.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Design Artifact & Stage** | Link to exploration, wireframe, or high-fidelity spec, plus current fidelity stage. |
| **Problem & User Goal** | Target persona, job-to-be-done, and success metric for this flow. |
| **Known Constraints** | Technical, legal, timeline, or design-system constraints. |
| **Feedback Requested** | Specific questions the presenter wants answered (e.g., nav clarity vs. visual hierarchy). |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Feedback Formula: [Observed UI Element] + [User/System Impact] + [Objective Standard/Heuristic] + [Optional Exploration Question].
- Stage-Gate Rule: Early wireframe critique = Flow & IA only; Mid-fidelity = Layout, Copy & Edge Cases; High-fidelity = Tokens, Accessibility & Polish.
- Opinion Filter: Ban 'I like/don't like' unless immediately followed by a user-goal or heuristic rationale.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Critiquing button border-radius or icon style during an early wireframe review when the core user flow is still broken.
- [!] Turning critique into a hippo-driven (highest-paid person's opinion) redesign session.
- [!] Ending a 45-minute review with 20 scattered comments and zero clear decisions on what changes.

### Verification Checklist
- [ ] 5-pillar objective design critique rubric (Goal Clarity, Hierarchy, Consistency, Edge Cases, Accessibility).
- [ ] Presenter pre-critique brief template (Problem, Stage, Constraints, Specific Questions).
- [ ] Structured feedback log categorizing notes into Blockers, Suggestions, and Testable Hypotheses.
- [ ] Post-critique decision summary with owners and next validation steps.
