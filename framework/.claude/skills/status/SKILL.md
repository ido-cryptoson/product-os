# /status — Project Dashboard

Scan the project and present a real-time status overview of all features, PRDs, and progress.

## Process

### 1. PRD Inventory
Scan `docs/prds/` and list every PRD with its status:

| Feature | PRD | Review | Dev Status |
|---------|-----|--------|------------|
| {name} | ✅ Created | ✅ APPROVED | 🔨 In Progress (60%) |
| {name} | ✅ Created | ⚠️ NEEDS_REVISION | ⏸ Blocked |
| {name} | ✅ Created | ❌ Not Reviewed | ⏳ Waiting |

### 2. Current Sprint
Read the TodoWrite state (if available) and present:
- Tasks in progress
- Tasks completed
- Tasks remaining
- Estimated completion (based on velocity)

### 3. Recent Activity
Run `git log --oneline -10` to show recent commits.

### 4. Test Health
Run the project's test command and report:
- Pass / fail count
- Last run timestamp
- Coverage (if available)

### 5. Blockers & Open Questions
Scan all PRDs and reviews for:
- Open questions (unchecked items in "Open Questions" sections)
- Unresolved critical/major findings from reviews
- Any `BLOCKED` or `NEEDS_REVISION` items

### Output Format
Present everything as a clean, scannable summary. Use this structure:

```
╔══════════════════════════════════════╗
║        PROJECT STATUS DASHBOARD      ║
╚══════════════════════════════════════╝

📋 FEATURES
  • Feature A .... APPROVED → In Dev (3/5 tasks)
  • Feature B .... NEEDS REVISION → Blocked
  • Feature C .... DRAFT → Awaiting Review

📊 PROGRESS
  Tasks: 8/15 complete (53%)
  ████████░░░░░░░

🧪 TESTS
  42 passed | 0 failed | 87% coverage

📝 RECENT COMMITS
  abc1234 feat(auth): add login endpoint
  def5678 test(auth): add login tests
  ...

🚧 BLOCKERS
  1. Feature B: 2 critical findings unresolved
  2. Feature C: "How should we handle X?" (open question)
```

If there are no blockers, say so explicitly. Good news is worth reporting.
