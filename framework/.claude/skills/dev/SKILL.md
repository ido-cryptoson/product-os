# /dev — Build from Approved PRD

Read an approved PRD, break it into atomic tasks, and build each one incrementally with tests. Never skip steps, never build big chunks.

## Prerequisites Check
Before writing ANY code:

1. **Read CLAUDE.md** — Load all project standards, patterns, and conventions
2. **Find the PRD** — Look in `docs/prds/` for the feature's PRD
3. **Check review status** — Look in `docs/reviews/` for the corresponding REVIEW file
4. **Verify approval** — The review verdict MUST be `APPROVED`
   - If no review exists → tell user to run `/verify` first
   - If verdict is `NEEDS_REVISION` or `BLOCKED` → tell user to address findings first
   - If `APPROVED` → proceed

## Phase 1: Task Breakdown
Break the PRD's functional requirements into atomic, ordered tasks:

- Each task = one logical unit of work (~10-50 lines of code)
- Order by dependency (data models → utilities → core logic → API → UI)
- Each task must be independently testable
- Use **TodoWrite** to track all tasks

Good task: "Create User model with email, name, and role fields"
Bad task: "Build the user system"

## Phase 2: Build Loop
For EACH task, follow this exact cycle:

```
1. Mark task as in_progress (TodoWrite)
2. Write the code (following CLAUDE.md standards)
3. Write tests for that code
4. Run the tests
5. If tests PASS → mark task complete, move to next
6. If tests FAIL → fix code, re-run tests (max 3 attempts)
7. If still failing after 3 attempts → stop and ask user
```

### Rules During Build
- **One task at a time.** Never start task N+1 before task N passes tests.
- **Read CLAUDE.md patterns.** Match existing code style, naming, file structure.
- **Test everything.** No untested code. Period.
- **Small commits.** If the user wants git commits, commit after each task.
- **Ask when blocked.** Don't guess on ambiguous requirements — ask the user.

## Phase 3: Integration Check
After ALL tasks are complete:

1. Run the full test suite (not just new tests)
2. Run linting / formatting checks
3. Run type checking if applicable
4. Cross-reference PRD requirements — verify each FR is implemented
5. Update `docs/status/STATUS-{feature-name}.md`:

```markdown
# Status: {Feature Name}
**Date:** {today}
**PRD:** {link}
**Status:** COMPLETE

## Tasks Completed
- [x] {task 1}
- [x] {task 2}
- ...

## Test Results
- Total: {n} | Passed: {n} | Failed: {n}
- Coverage: {%}

## Requirements Coverage
| Requirement | Implemented | Tested |
|------------|-------------|--------|
| FR-1 | ✅ | ✅ |
| FR-2 | ✅ | ✅ |

## Notes
{any deviations from PRD, decisions made during implementation}
```

## Phase 4: Done
Present to the user:
- Summary of what was built
- Test results
- Any deviations from the PRD
- Suggest: "Run `/test` for a full validation, or `/status` for the dashboard."
