# The Conference Playbook: agent instructions

Static HTML/JavaScript conference planner, plus an optional Cloudflare Pages Function for AI planning and a Python PDF build. Read [docs/ai/workspace.md](docs/ai/workspace.md) for branches, checks and the next step before starting.

## Work on the right branch

- Current work is on `develop/conference-playbook-v5`. `main` is older and feeds the production site.
- Use one branch and one writer per task. Keep `backup/*` branches as they are; never force-push or rewrite history.
- Every pushed branch can create a public Cloudflare Pages preview. Start commit messages with `[CF-Pages-Skip]` when no preview is wanted. GitHub checks still run.

## Set up and check

```sh
bash scripts/agent-setup.sh
bash scripts/agent-check.sh
```

Neither needs credentials. The check runs the same steps as `.github/workflows/content-check.yml`, plus a local serving test.

## Keep these in sync

- `content/playbook-v1.3.snapshot.json` is a reviewed freeze. Do not edit guide or template text without a new reviewed version; see [docs/CONTENT_PIPELINE.md](docs/CONTENT_PIPELINE.md).
- After changing the assistant sources in `src/` or `functions/`, run `npm run build:assistant`. After changing assets or content, run `python scripts/build.py`. Commit the regenerated files.
- Browser storage key `conference-playbook-integrated-v5` holds people's saved plans. Do not rename it or drop a migration.

## Boundaries

- Do not deploy, change Cloudflare settings or enable production AI without the owner's approval.
- Do not run `npm run eval:assistant` with `--live`; it makes paid provider calls. The default offline run is fine.
- Never commit `.dev.vars`, `.env` files, keys, participant details or real plans. This repository is public; use fictional examples.
- Attendee feedback is the last phase. Do not send invitations.
