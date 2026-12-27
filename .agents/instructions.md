# AI Coding Agent Instructions — DurableFlow

Read and follow these repository conventions on every task.

## 1. Package Managers & Tooling (Strict)
- Use **`pnpm`** for the Turborepo monorepo workspace and **`shadcn`** CLI commands (`pnpm dlx shadcn@latest add ...`).
- Use **`bun`** or **`bunx`** (`bun x`) for all other scripts, package execution, and microservices.
- **NEVER** use `npm` or `npx`.

## 2. Branching & Release Strategy
- Two protected branches:
  - **`dev`** — primary / default integration branch.
  - **`main`** — production branch.
- **Direct commits/pushes to `dev` and `main` are forbidden.** All changes must go through a Pull Request.
- Head branches are automatically deleted on PR merge.
- Branch naming convention: `<type>/APP-XXXX-short-description` (e.g., `feat/APP-0001-durable-leases`).

## 3. Commit & PR Title Format (Mandatory)
Every commit message and PR title MUST follow:

```
<type>(APP-XXXX): <Short description>
```

Allowed `<type>` values: `feat`, `fix`, `chore`.  
Examples:
- `feat(APP-0001): Add PostgreSQL durable step ledger`
- `fix(APP-0002): Handle expired worker lease reclamation`
- `chore(APP-0003): Initialize Turborepo monorepo with pnpm and bun`

## 4. Pull Request Description Template
Every PR must include these exact sections:
- **Summary**
- **What's changed**
- **Out of Scope**
- **Live QA Instructions** (as a Markdown checklist `- [ ] ...`)

See `.github/pull_request_template.md`.
