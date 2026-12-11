---
name: deploy
description: Deploy an app to Vercel and publish it at a requested <sub>.gotors.dev subdomain. Use when asked to deploy, redeploy, ship, host or put something online on Vercel, or to give an app a domain like foo.gotors.dev.
---

# Vercel deploy (gotors.dev)

## Account facts (already set up)

- CLI: `vercel` in PATH, logged in as **diego31-10**. Default scope is team
  **diego31-10s-projects** (`team_V9O9D7cktDlFAdNzE1nRxiil`).
- **No token needed.** The CLI reuses `~/.local/share/com.vercel.cli/auth.json`
  and refreshes it on its own. `VERCEL_TOKEN` is only for CI or another machine:
  `export VERCEL_TOKEN=$(python3 -c "import json;print(json.load(open('$HOME/.local/share/com.vercel.cli/auth.json'))['token'])")`
- `gotors.dev` belongs to the team. Apex is attached to the project `gotors.dev`.
  DNS lives at **name.com** (external). The wildcard record
  `CNAME * -> cname.vercel-dns.com` is **already configured**, so any new
  subdomain resolves as soon as it is added to a project.

## Steps

1. **Preflight:** `vercel whoami` must print `diego31-10`. If not, stop and tell
   the user to run `vercel login` (never run it yourself).
2. **Sanity check the app:** there must be a build/start setup (`package.json`,
   `index.html`, framework config). Never upload `node_modules`, `.git`,
   `.env*` or `.vercel`.
3. **Link** (idempotent, one project per app):
   `vercel link --yes --project <slug> --scope diego31-10s-projects`
   `<slug>` = short kebab-case name of the app.
4. **Deploy:** `vercel deploy --prod --yes` and keep the printed `https://...`
   production URL.
5. **Attach the subdomain** (only what the user asked for):
   `vercel domains add <sub>.gotors.dev <slug>`
   If no subdomain was given, use `<slug>.gotors.dev` and say so.
6. **Verify for real, do not assume:**
   - `dig +short <sub>.gotors.dev CNAME` → must include `cname.vercel-dns.com`.
   - `curl -sI https://<sub>.gotors.dev` → `200`/`3xx`. DNS is instant; the
     first HTTPS request may take ~10s while Vercel issues the certificate, so
     retry a few times before declaring failure.
   - If DNS is empty, only the user can fix it (name.com login): give the exact
     record — type `CNAME`, name `<sub>`, value `cname.vercel-dns.com` — and ask
     them to add it. Wait for their confirmation, then re-check once. No loops.
7. **Report:** project name, production URL, public URL, and whether DNS was
   already working or pending.

## Rules

- Non-interactive only: always `--yes`; never `vercel dev`, never `vercel login`.
- Destructive commands (`vercel project rm`, `vercel rm`) need
  `--confirm-name <name>` and explicit user approval. `--yes` does not approve.
- `vercel link` writes `.env.local` with `VERCEL_OIDC_TOKEN`; it is gitignored.
  Never commit or print it.
- Env vars: `printf %s "$VALUE" | vercel env add KEY production` (stdin, no echo).
- Redeploying the same `<slug>` keeps the same project and domain; that is the
  normal update path.
- If the build fails on Vercel but passes locally, check Node version and
  framework preset (`vercel.json`) before touching app code.
