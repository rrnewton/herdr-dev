# herdr — Project Conventions

This file documents conventions for working in the **herdr** repository. It is
read by Claude Code (and other agents) at the start of a session, so keep it
accurate and concise.

## What this is

herdr is a **TypeScript** project. Build and check tasks are orchestrated with a
**Makefile** — `make` is the canonical entry point. The npm scripts in
`package.json` mirror the Make targets for convenience, but prefer `make`.

## Build & check workflow

| Command          | What it does                                              |
| ---------------- | -------------------------------------------------------- |
| `make`           | Default target: runs `typecheck` then `build`.           |
| `make deps`      | Installs dependencies (`npm install`).                   |
| `make typecheck` | Runs the type checker (`tsc --noEmit`), no output emitted. |
| `make build`     | Type-checks, then compiles `src/` to `dist/` (`tsc`).    |
| `make clean`     | Removes build artifacts (`dist/`).                       |

The Makefile invokes the locally-installed compiler at
`./node_modules/.bin/tsc`, so run `npm install` (or `make deps`) once after
cloning. Do **not** rely on a global `tsc`.

### Always typecheck before committing

`make typecheck` must pass with **zero errors** before any commit. Treat type
errors as build failures.

## Type safety

`tsconfig.json` enables `strict` mode plus extra checks (`noUnusedLocals`,
`noUnusedParameters`, `noImplicitReturns`, `noFallthroughCasesInSwitch`,
`noUncheckedIndexedAccess`). Keep these on. Avoid `any`; prefer precise types,
`unknown` for genuinely-unknown inputs, and explicit return types on exported
functions.

## Directory structure

```
herdr/
├── src/                # TypeScript source (entry point: src/index.ts)
├── dist/               # Compiled output (gitignored)
├── node_modules/       # Dependencies (gitignored)
├── Makefile            # Build orchestration — the canonical entry point
├── tsconfig.json       # Strict compiler configuration
├── package.json        # Package metadata + dev dependencies
├── package-lock.json   # Locked dependency versions
├── .gitignore          # Ignored paths (node_modules/, dist/, …)
└── CLAUDE.md           # This file
```

- New source files go under `src/`. Mirror the runtime layout in `dist/`.
- Keep modules small and single-purpose; export a clear public API.

## Code style

- Two-space indentation, semicolons, double quotes (consistent with existing
  files).
- Prefer named exports over default exports.
- Document exported functions/types with a short doc comment.
- Keep functions pure where practical; isolate side effects (I/O, logging).

## Source control & issue tracking

- This repo uses **git**.
- The **`gh` CLI is installed and authenticated** — use it for GitHub
  operations (PRs, issues, releases) rather than manual web steps.
- Work is tracked with **GitHub issues on the user's fork**. When starting or
  finishing a unit of work, check for and reference the relevant issue
  (e.g. `gh issue list`, `gh issue view <n>`, and reference `#<n>` in commits/PRs).
- Make small, focused commits with clear messages.

## Environment notes

- Node.js 16.x is available. The system `npm`/`npx` on `PATH` may be a
  policy-blocked stub; if `npm install` fails with a "direct installs are not
  allowed" message, use the real npm via
  `node /usr/lib/node_modules/npm/bin/npm-cli.js <args>` and prefix network
  commands with `with-proxy` (e.g. `with-proxy <npm> install`).
