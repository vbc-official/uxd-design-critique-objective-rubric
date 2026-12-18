<#
.SYNOPSIS
PowerShell runner for standalone skill repository uxd-design-critique-objective-rubric.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/uxd-design-critique-objective-rubric'
)

$ErrorActionPreference = 'Stop'
$SkillId = '300'
$SkillSlug = 'uxd-design-critique-objective-rubric'
$RepoUrl = 'https://github.com/vbc-official/uxd-design-critique-objective-rubric.git'

$RequiredInputs = @(
    @{ Field = 'Design Artifact & Stage'; Detail = 'Link to exploration, wireframe, or high-fidelity spec, plus current fidelity stage.' },
    @{ Field = 'Problem & User Goal'; Detail = 'Target persona, job-to-be-done, and success metric for this flow.' },
    @{ Field = 'Known Constraints'; Detail = 'Technical, legal, timeline, or design-system constraints.' },
    @{ Field = 'Feedback Requested'; Detail = 'Specific questions the presenter wants answered (e.g., nav clarity vs. visual hierarchy).' }
)
$Checklist = @(
    '5-pillar objective design critique rubric (Goal Clarity, Hierarchy, Consistency, Edge Cases, Accessibility).',
    'Presenter pre-critique brief template (Problem, Stage, Constraints, Specific Questions).',
    'Structured feedback log categorizing notes into Blockers, Suggestions, and Testable Hypotheses.',
    'Post-critique decision summary with owners and next validation steps.'
)

$WorkflowSteps = @(
    @{ Step = 'Set Context Before Showing Pixels (2-Minute Frame)'; Actions = @('Presenter states: 1) User problem & goal, 2) Fidelity stage & what is out of scope, 3) Specific feedback questions.', 'Confirm reviewers understand the constraints before evaluating the solution.') },
    @{ Step = 'Evaluate Against the 5-Pillar Objective Rubric'; Actions = @('Score/review Pillar 1 (Goal & Flow Clarity): Can the target user complete the primary task with minimal friction?', 'Score/review Pillars 2-5: Information Hierarchy & Scannability, System & Token Consistency, Edge Cases & Non-Ideal States, Accessibility & Ergonomics.') },
    @{ Step = 'Frame Feedback Constructively & Actionably'; Actions = @('Use the Observation -> Impact -> Question/Suggestion format (e.g., ''Because X is below the fold, first-time users may miss Y. Have we tested placing it near Z?'').', 'Tag each note as Blocker (must resolve), Suggestion (consider), or Question (clarify).') },
    @{ Step = 'Separate Exploration from Prescription'; Actions = @('Keep problem identification distinct from live redesigning; avoid hijacking the session to art-direct pixels.', 'Capture dissenting opinions and open risks as testable hypotheses for 5-user usability testing or A/B tests.') },
    @{ Step = 'Summarize Decisions & Next Steps'; Actions = @('Recap agreed changes, unresolved questions needing research/eng input, and owner/timeline before ending.', 'Log decisions directly in the Figma file or ticket so context is preserved.') }
)
$Rules = @(
    'Feedback Formula: [Observed UI Element] + [User/System Impact] + [Objective Standard/Heuristic] + [Optional Exploration Question].',
    'Stage-Gate Rule: Early wireframe critique = Flow & IA only; Mid-fidelity = Layout, Copy & Edge Cases; High-fidelity = Tokens, Accessibility & Polish.',
    'Opinion Filter: Ban ''I like/don''t like'' unless immediately followed by a user-goal or heuristic rationale.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Running Objective, User-Goal-Focused Design Critiques'
            Category = 'UI/UX & Design Systems'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
