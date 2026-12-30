# AI workspace notes

Shared by Claude and Codex. Migration date: 2026-12-29 (America/Chicago). The short rules are in [AGENTS.md](../../AGENTS.md); product status stays in [PROJECT_STATUS.md](../PROJECT_STATUS.md). This repository is public, so keep personal, attendee and planning material out of these notes.

## Migration plan

Written before any other file changed.

1. Base the work on `develop/conference-playbook-v5`, where current planner work lives, not on `main`.
2. Run the existing CI checks unchanged to get a baseline.
3. Add `AGENTS.md`, a `CLAUDE.md` that imports it, `scripts/agent-setup.sh` and `scripts/agent-check.sh`.
4. Reuse `package-lock.json`, `requirements-print.txt`, `.node-version` and the current CI commands. No application, content, manifest, workflow or hosting change.
5. Open one reviewable pull request into the development branch. Do not merge or deploy.

## Research used

- [Claude Code memory](https://code.claude.com/docs/en/memory): keep instruction files under 200 lines. A `CLAUDE.md` containing `@AGENTS.md` works in sessions that cannot read `AGENTS.md` directly.
- [Claude Code best practices](https://code.claude.com/docs/en/best-practices) and [developer discussion](https://github.com/anthropics/claude-code/issues/995): supplied by the operator as the basis for short instructions with runnable checks.
- [npm ci](https://docs.npmjs.com/cli/v11/commands/npm-ci/): installs exactly the lockfile and never rewrites it. Lifecycle scripts run by default; here `postinstall` only copies public files into the ignored `dist/`.
- [Python venv](https://docs.python.org/3/library/venv.html): keeps the print dependencies out of the system Python.
- [Cloudflare Pages GitHub integration](https://developers.cloudflare.com/pages/configuration/git-integration/github-integration/): a `[CF-Pages-Skip]` commit message prefix omits the deployment.
