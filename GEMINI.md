# Project Standards

## Environment Management
- All Python operations MUST use the virtual environment located at `.venv/`.
- Ensure the interpreter path is set to `./.venv/bin/python` for all execution contexts and IDE configurations.
- Verify environment activation before running any scripts: `source .venv/bin/activate && python <script>.py`.

## Git Standards
- Do not stage or commit changes without explicit instructions.
- Only stage specific files required for the task.
- Use concise, issue-focused commit messages.

## Development Lifecycle
- Follow the Research -> Strategy -> Execution -> Validation cycle.
- All code changes MUST include corresponding verification (unit tests or validation scripts).
- Prioritize architectural integrity and avoid hacks.
