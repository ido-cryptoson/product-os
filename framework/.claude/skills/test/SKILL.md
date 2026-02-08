# /test — Comprehensive Test & Validation

Run the full test suite, check coverage, and validate all PRD requirements are tested.

## Process

### Step 1: Read Standards
Read CLAUDE.md to find:
- Test command (e.g., `npm run test`, `pytest`, `go test ./...`)
- Lint command
- Type check command
- Coverage tool / threshold

### Step 2: Run Tests
Execute in order:
1. **Unit tests** — Run the project's test command
2. **Linting** — Run the linter
3. **Type checking** — Run type checker if applicable
4. **Coverage** — Generate coverage report if available

### Step 3: Analyze Results
For each category, report:
- Pass / Fail count
- Any errors with file + line number
- Coverage percentage (if available)

### Step 4: PRD Cross-Reference (if applicable)
If there are PRDs in `docs/prds/`:
1. List every functional requirement from the PRD
2. Check if each requirement has corresponding tests
3. Flag any untested requirements

### Step 5: Report
Present results in this format:

```
═══ TEST RESULTS ═══

  Tests:     42 passed, 0 failed
  Lint:      ✅ Clean
  Types:     ✅ No errors
  Coverage:  87% (threshold: 80%)

  Untested Requirements: None

  Verdict: ✅ ALL CLEAR
```

If anything fails, present the failures clearly and ask: "Want me to fix these, or should we investigate first?"
