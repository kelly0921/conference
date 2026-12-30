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

## Branches on 2026-12-29

| Branch | Commit | Relationship |
| --- | --- | --- |
| `develop/conference-playbook-v5` | `5ea96273524cea90eb5ce54eaa3ab48005f20b8c` | Current work and the base of this migration; open in [PR #2](https://github.com/kelly0921/conference/pull/2) to `main` |
| `main` | `1b7a1025dd25158a01e0014e8ea6b5e944bcf726` | 13 commits behind development, none ahead |
| `backup/ai-workspace-2026-12-29` | `1b7a1025dd25158a01e0014e8ea6b5e944bcf726` | Same commit as `main`, so it does **not** contain the 13 development commits |

There is no `backup/local-2026-11-23` branch here. Nothing was merged or reconciled during the migration.

## Hosting

- Cloudflare Pages builds pushed branches; `main` is the production branch. Merging PR #2 would therefore update the live site, which is a release decision, not part of this migration.
- The merge commit for a documentation-only change into the development branch also needs the `[CF-Pages-Skip]` prefix, or that preview rebuilds.
- `.node-version` was already present and selects Node 22 for hosted builds. Leave it alone.
- See [AI_SETUP.md](../AI_SETUP.md) for the build command and preview bindings.

## Check results

Run on Linux with Node 22.24.0 and Python 3.13.18; GitHub Actions uses Node 22 and Python 3.12.

| Check | Result |
| --- | --- |
| Setup from the lockfile and `requirements-print.txt` | Passed; no tracked files changed |
| Python content and pipeline tests | 10 passed |
| TypeScript check, client bundle and source fingerprint | Passed |
| Assistant tests | 18 passed |
| Accuracy and evaluator tests (offline) | 99 passed |
| Planner and runtime tests | 43 passed |
| Reproducible web and PDF build, 31-page validation | Passed |
| Static `dist/` serving | Page, scripts, styles and workbook returned the built bytes |
| `npm run dev:assistant` (run separately) | Page returned 200; `/api/assistant` returned 200 with AI unavailable, as expected without a key |

The baseline checks also passed before any migration file was added. Not checked: a real browser, live AI answers, the hosted preview, production, Windows, or the manual release checks listed in the [release QA](../PLANNER_RELEASE_QA_2026-10-13.md).

On Windows, run the scripts from Git Bash; set `PYTHON=python` if `python3` is not on the path. This route has not been tested.

## Continue from here

```sh
git fetch origin
git switch develop/conference-playbook-v5
git pull --ff-only
git switch -c <task-branch>
bash scripts/agent-setup.sh
bash scripts/agent-check.sh
```

Preview the static site with `python3 -m http.server 4173 --bind 127.0.0.1`, or the site plus the AI endpoint with `npm run dev:assistant` on port 4174.

Next product step: decide whether PR #2 is ready, using the open release checks in [PROJECT_STATUS.md](../PROJECT_STATUS.md). At the end of a session, update that file with what changed and this one only if the setup, branches or checks changed.
