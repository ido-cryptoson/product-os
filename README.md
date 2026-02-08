<p align="center">
  <h1 align="center">Product OS</h1>
  <p align="center">
    <strong>An AI-powered product development framework for Claude Code</strong>
  </p>
  <p align="center">
    Go from idea → PRD → review → code → tests in one workflow.<br/>
    No more unvalidated features. No more skipped tests. No more guessing.
  </p>
</p>

---

## What is this?

Product OS is a set of **slash commands** for [Claude Code](https://docs.anthropic.com/en/docs/claude-code) that enforces a disciplined product development workflow:

```
/create  →  /verify  →  /dev  →  /test  →  /status
  idea      review      build    validate   dashboard
```

Each command is a Claude Code **skill** — a markdown file that tells Claude exactly how to behave. Together they create a system where:

- Every feature starts with a proper PRD (not just "build me X")
- 4 AI reviewers catch gaps before code is written
- Code is built incrementally, task-by-task, with tests
- Nothing ships without validation

## Quick Start

### Option 1: Setup script

```bash
# Clone the repo
git clone https://github.com/YOUR_USERNAME/product-os.git

# Run the setup in your project
cd /path/to/your/project
bash /path/to/product-os/setup.sh
```

### Option 2: Manual copy

```bash
# Copy the framework into your project
cp -r product-os/framework/.claude /path/to/your/project/
cp -r product-os/framework/docs /path/to/your/project/
cp product-os/framework/CLAUDE.md /path/to/your/project/
```

### Option 3: One-liner (if repo is public)

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/product-os/main/install.sh)
```

Then **edit `CLAUDE.md`** in your project root to match your stack, and you're ready to go.

## The Five Commands

### `/create` — PRD Generator

Generates a structured Product Requirements Document through iterative Q&A.

**What it does:**
1. Asks 3-5 discovery questions about your idea
2. Challenges you with edge cases and "what ifs"
3. Generates a full PRD with user stories, requirements, metrics
4. Saves to `docs/prds/PRD-{feature}.md`

```
You:     /create
Claude:  "Tell me about this feature. Who is it for?"
You:     "A notification system for when orders ship"
Claude:  "What happens if the user has notifications disabled?"
         "Should we batch notifications or send immediately?"
         "What channels — email, push, in-app?"
         ...
Claude:  → generates PRD-shipping-notifications.md
```

### `/verify` — Multi-Perspective Review

Spawns 4 parallel AI reviewers to scrutinize the PRD before any code is written.

| Reviewer | Checks |
|----------|--------|
| Product Manager | User stories, success metrics, scope |
| Tech Lead | Feasibility, architecture fit, risks |
| QA Engineer | Testability, edge cases, acceptance criteria |
| Security | Auth, data privacy, input validation |

Outputs a review with severity-rated findings and a verdict: **APPROVED**, **NEEDS_REVISION**, or **BLOCKED**.

### `/dev` — Incremental Builder

Reads the approved PRD + your project standards (CLAUDE.md), then builds feature task-by-task:

1. Breaks PRD into atomic tasks (~10-50 lines each)
2. Builds one task at a time
3. Writes tests for each task
4. Only moves to the next task when tests pass
5. Runs full integration check at the end

### `/test` — Test & Validate

Runs your full test suite, linting, type checking, and cross-references against PRD requirements to flag anything untested.

### `/status` — Project Dashboard

Shows a real-time overview of all features, PRDs, progress, test health, and blockers.

## Project Structure

After installation, your project will have:

```
your-project/
├── .claude/
│   ├── skills/
│   │   ├── create/SKILL.md     # /create command
│   │   ├── verify/SKILL.md     # /verify command
│   │   ├── dev/SKILL.md        # /dev command
│   │   ├── test/SKILL.md       # /test command
│   │   └── status/SKILL.md     # /status command
│   └── settings.json           # Hooks (auto-format, etc.)
├── docs/
│   ├── prds/                   # Generated PRDs
│   ├── reviews/                # Review reports
│   └── status/                 # Status snapshots
└── CLAUDE.md                   # Your project standards
```

## Configuring CLAUDE.md

The `CLAUDE.md` file is the brain of the system — it tells Claude how YOUR project works. You **must** customize it. Key sections:

| Section | What to fill in |
|---------|----------------|
| Architecture | Your stack, API pattern, deployment |
| Directory Structure | Where things live in your codebase |
| Code Standards | Style rules, patterns, conventions |
| Testing | Test commands, framework, coverage targets |
| Git Conventions | Branch naming, commit format |

See the [template](framework/CLAUDE.md) for the full structure.

## Hooks

Product OS includes a `.claude/settings.json` with optional hooks that run automatically:

- **PostToolUse** — Runs after Claude writes/edits files (e.g., auto-format with Prettier)
- **PreToolUse** — Runs before writes (e.g., block writes to protected files)

Edit `.claude/settings.json` to add your own. Example — auto-format with Prettier:

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Write|Edit",
        "hooks": [
          {
            "type": "command",
            "command": "npx prettier --write \"$TOOL_INPUT_FILE_PATH\""
          }
        ]
      }
    ]
  }
}
```

## How It Compares

| Capability | Cursor (original post) | Claude Code + Product OS |
|-----------|----------------------|--------------------------|
| Custom commands | .cursor/rules/*.mdc | .claude/skills/*/SKILL.md |
| Project rules | RULES.md | CLAUDE.md |
| Automated hooks | Limited | Full Pre/PostToolUse hooks |
| Parallel reviewers | Sequential | Parallel subagents |
| Memory | .cursorrules file | CLAUDE.md + memory system |

## FAQ

**Do I need Claude Code?**
Yes. Product OS uses Claude Code's skills system. It won't work in the regular Claude chat or API.

**Can I add my own commands?**
Absolutely. Create a new directory in `.claude/skills/` with a `SKILL.md` file. The directory name becomes the slash command.

**Does it work with any language/framework?**
Yes. The commands are language-agnostic. You configure your specific stack in `CLAUDE.md`.

**Can I customize the review perspectives?**
Yes. Edit `.claude/skills/verify/SKILL.md` to change, add, or remove reviewers.

## Contributing

PRs welcome! See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

Ideas for contributions:
- New slash commands (e.g., `/deploy`, `/migrate`, `/refactor`)
- Better prompts for existing commands
- Framework-specific CLAUDE.md templates (Next.js, Rails, Django, etc.)
- Hook recipes

## License

MIT — use it however you want.
