# /verify — Multi-Perspective PRD Review

Simulate a full team review of a PRD. Four reviewers examine it in parallel, each from their own angle. No code gets written until this passes.

## Input
1. Check `docs/prds/` for PRD files
2. If multiple PRDs exist, ask the user which one to verify
3. If only one exists, use that one
4. Read the PRD fully before proceeding

## Review Process

Use the **Task tool** to spawn 4 parallel subagents, one for each reviewer perspective. Each subagent reads the PRD and CLAUDE.md, then produces findings.

### Reviewer 1: Product Manager
Prompt the subagent with:
> Review this PRD as a senior Product Manager. Check:
> - Are user stories complete, specific, and testable?
> - Do success metrics align with the stated problem?
> - Is scope clearly defined with explicit out-of-scope items?
> - Are priorities (Must/Should/Could) realistic for the timeline?
> - Is there a clear definition of done?
> Rate each finding as Critical / Major / Minor.

### Reviewer 2: Tech Lead
Prompt the subagent with:
> Review this PRD as a Tech Lead. Read CLAUDE.md first for project standards. Check:
> - Is this technically feasible with our current stack?
> - Are there performance or scalability concerns?
> - Does this conflict with existing architecture or patterns?
> - Are API contracts and data models implied or explicit?
> - What technical risks or unknowns exist?
> Rate each finding as Critical / Major / Minor.

### Reviewer 3: QA Engineer
Prompt the subagent with:
> Review this PRD as a QA Engineer. Check:
> - Can every functional requirement be tested?
> - Are all edge cases identified with expected behaviors?
> - Are acceptance criteria specific and measurable?
> - What test scenarios are missing?
> - Are error states and failure modes defined?
> Rate each finding as Critical / Major / Minor.

### Reviewer 4: Security Reviewer
Prompt the subagent with:
> Review this PRD as a Security Engineer. Check:
> - Are authentication and authorization requirements defined?
> - Is sensitive data identified and protected?
> - Are input validation requirements specified?
> - Are there data privacy or compliance considerations?
> - What attack vectors should be considered?
> Rate each finding as Critical / Major / Minor.

## Output
After all 4 subagents return, compile into `docs/reviews/REVIEW-{feature-name}.md`:

```markdown
# Review: {Feature Name}
**PRD:** {link to PRD file}
**Date:** {today}
**Verdict:** {APPROVED | NEEDS_REVISION | BLOCKED}

## Summary
{2-3 sentence overall assessment}

## Critical Findings
{Any finding rated Critical — these MUST be resolved}

## Major Findings
{Should be resolved before development}

## Minor Findings
{Nice to fix, not blocking}

## Questions for Author
1. {specific questions that need answers}

## Recommended Changes
- [ ] {actionable change 1}
- [ ] {actionable change 2}
```

## Verdict Rules
- **APPROVED**: Zero critical findings, ≤2 major findings
- **NEEDS_REVISION**: Any critical findings OR >2 major findings
- **BLOCKED**: Fundamental feasibility or scope concerns

After generating the review, present the verdict and top 3 findings to the user. Ask: "Want to address these and re-verify, or proceed to /dev?"
