# /create — PRD Generator

Generate a structured Product Requirements Document through iterative discovery. Don't just write — challenge, question, and refine.

## Process

### Phase 1: Discovery
Ask the user 3-5 targeted questions. Do NOT proceed until answered:

1. **Who is this for?** — User persona, segment, job-to-be-done
2. **What problem does it solve?** — Pain point, current workaround
3. **What does success look like?** — Measurable outcome, metric
4. **What are the constraints?** — Timeline, tech stack, team size, dependencies
5. **Anything similar exist?** — Competitors, prior art, internal precedent

### Phase 2: Edge Case Ping-Pong
Challenge the idea with hard questions. Ask 2-3 rounds:

- "What happens when [edge case]?"
- "Have you considered [non-functional requirement]?"
- "How does this interact with [existing feature]?"
- "What if the user does [unexpected thing]?"
- "What's the failure mode for [scenario]?"

Continue until the user says they're satisfied or you've covered: error states, permissions, performance under load, empty states, migration/backwards compatibility.

### Phase 3: Generate PRD
Create the file at `docs/prds/PRD-{feature-name}.md` with this structure:

```markdown
# PRD: {Feature Name}
**Author:** {user}
**Date:** {today}
**Status:** DRAFT

## Problem Statement
{1-2 paragraphs: who has this problem, why it matters, what happens if we don't solve it}

## User Stories
- As a {persona}, I want {action} so that {outcome}
- ...

## Functional Requirements
| ID | Requirement | Priority | Testable? |
|----|------------|----------|-----------|
| FR-1 | ... | Must | Yes |
| FR-2 | ... | Should | Yes |

## Non-Functional Requirements
- **Performance:** {response time, throughput}
- **Security:** {auth, data protection}
- **Scalability:** {expected load, growth}
- **Accessibility:** {WCAG level, considerations}

## Edge Cases & Error Handling
| Scenario | Expected Behavior |
|----------|------------------|
| ... | ... |

## Success Metrics
| Metric | Current | Target | How Measured |
|--------|---------|--------|-------------|
| ... | ... | ... | ... |

## Out of Scope
- {explicitly excluded items}

## Open Questions
- [ ] {unresolved items}

## Dependencies
- {other teams, services, APIs}
```

### Phase 4: Summary
After generating, present:
1. A one-paragraph summary
2. The file path
3. Ask: "Ready for /verify, or want to revise?"
