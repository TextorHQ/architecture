# Contributing to this repo

This repo holds the shared LikeC4 landscape: how Textor's projects fit together, and what open source can stand in at each seam. People, agents and outside contributors read it.

- `spec/spec.c4` is the only place element kinds, relationship kinds and tags are declared. Keep it short. Every repo picks it up on its next fetch, so a change here can break their builds.
- `landscape/` holds one element per Textor project, the outside services, and the seams. A repo's own parts live in that repo's `architecture/` folder, never here.
- Links between two repos live here, in `landscape/textor.c4`. LikeC4 shows a link across projects only on the source side, so the landscape is where "who uses Loom" is answered.
- A seam is an open standard. Our product and each outside option point at it with `-[implements]->`. Options are candidates, not endorsements; link each to its source.
- Every Textor element carries `#open`, `#closed` or `#planned`, a `link` to its source when public, and `metadata { license }`.
- Keep element ids and view ids stable. Repos import them and the explorer links to them. Renaming one is breaking: mark the commit `!`.
- Run `npm run validate` before you push. Run `scripts/workspace.sh` then `npm run explore` to see every repo together.
- Pin exact versions: npm with `--save-exact`, GitHub Actions by commit SHA with the tag in a comment. The likec4 version in `package.json` is the one every repo's check uses.
- Write by short words, active voice, sentence case. Titles and descriptions are read by people on textorhq.com.
- Commits use lowercase Conventional Commits (`feat:`, `fix:`, `docs:`). `CHANGELOG.md` is built from them.

## Adding a repo

1. In the repo, add `architecture/likec4.config.json` with `"name": "<repo>"` and `"include": { "paths": ["../.textor/spec"] }`.
2. Add `architecture/<repo>.c4`. Import only from `textor`: `import { textor } from 'textor'`.
3. Add `.textor/` to its `.gitignore`, and call the shared check from its CI (see `.github/workflows/check.yml`).
4. Add the repo to `repos.txt` here.

Every repo with a model carries the same agent skill at `.claude/skills/architecture/SKILL.md`. Keep the copies identical: change this one, then copy it to the others.

## Using the MCP server

`.mcp.json` runs the LikeC4 MCP server over `.likec4/workspace/`. Run `npm ci` and `scripts/workspace.sh` first. Ask it things like "what depends on Loom" or "what can stand in for Treadle".
