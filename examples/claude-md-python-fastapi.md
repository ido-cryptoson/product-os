# Project: [App Name]

## Architecture
- **Stack**: Python 3.12, FastAPI, SQLAlchemy 2.0, PostgreSQL
- **Auth**: JWT via python-jose
- **Task Queue**: Celery + Redis
- **Deployment**: Docker + AWS ECS

## Directory Structure
```
app/
  api/
    routes/     — FastAPI route handlers
    deps/       — Dependency injection (auth, db session)
  core/         — Config, security, constants
  models/       — SQLAlchemy ORM models
  schemas/      — Pydantic request/response schemas
  services/     — Business logic layer
  repositories/ — Database query layer
  tasks/        — Celery async tasks
tests/
  api/          — Route tests
  services/     — Service tests
  conftest.py   — Fixtures
docs/
  prds/         — Product Requirements Documents
  reviews/      — PRD review reports
  status/       — Feature status reports
```

## Code Standards
- Type hints on all functions — no `Any` without justification
- Pydantic models for all API inputs and outputs
- Repository pattern for all database access
- Raise `HTTPException` only in route handlers, not in services
- Max function: 30 lines. Max file: 200 lines.
- Use `async def` for all route handlers

## Naming Conventions
- Files: snake_case (`user_service.py`)
- Classes: PascalCase (`UserService`)
- Functions: snake_case (`get_user_by_id`)
- Constants: SCREAMING_SNAKE (`MAX_RETRIES`)

## Testing
- **Framework**: pytest + httpx (async)
- **Run tests**: `pytest`
- **Run lint**: `ruff check .`
- **Run types**: `mypy app/`
- **Run format**: `ruff format .`
- Every endpoint needs a test
- Minimum coverage: 80%

## Git Conventions
- Branches: `feat/name`, `fix/name`, `chore/name`
- Commits: `type(scope): description`
- No direct commits to main

## Product OS Workflow
- Every feature starts with `/create`
- No code without an approved PRD
- `/verify` must pass before `/dev`
- `/dev` builds task-by-task with tests
- `/test` validates before shipping
- `/status` for dashboard
