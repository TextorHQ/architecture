# Textor architecture

How Textor's projects fit together, and what open source can stand in at each seam. Written in [LikeC4](https://likec4.dev), so the diagrams stay in step with the text.

- **Explore it** at [textorhq.com/architecture](https://textorhq.com/architecture/).
- **Each repo** describes its own parts in its `architecture/` folder and imports the shared landscape from here.
- **Agents** can ask the model questions through the LikeC4 MCP server (see `AGENTS.md`).

## What is here

| Path | What it holds |
| --- | --- |
| `spec/` | The element kinds, relationship kinds and tags every Textor model uses |
| `landscape/` | One element per Textor project, the services we rely on, the seams and the open-source options at each |
| `repos.txt` | The repos whose `architecture/` folders join the workspace |
| `scripts/workspace.sh` | Builds the whole workspace in `.likec4/workspace/` |
| `scripts/fetch.sh` | Fetches the spec and landscape into another repo's `.textor/` |
| `.github/workflows/check.yml` | The check other repos call from their CI |

## Run it

```sh
npm ci
scripts/workspace.sh
npm run explore
```

## Seams

A seam is an open standard where you can swap a Textor piece for another. The landscape shows each seam, the Textor piece that fills it, and outside options that can too.

| Seam | Standard | Textor piece |
| --- | --- | --- |
| Identity | OpenID Connect, SCIM | Treadle |
| Agent memory | MCP | Mordant |
| Static hosting | Static files over HTTPS | GitHub Pages |
| Object storage | S3 API | Cloudflare R2 |

## Domains

Every Textor name follows one rule, so you can guess where a thing lives.

| What | Where | Today |
| --- | --- | --- |
| A product people buy | Its own domain: `<product>.app` for the site, `docs.` for docs, `app.` for the hosted app, `api.` for the API | `mordant.app`, `millhands.app` |
| A shared open-source part | `<name>.textorhq.com`, which holds its docs | `loom.textorhq.com`, `treadle.textorhq.com` |
| Sign-in for every product | `id.textorhq.com` | planned |
| The company story | Paths on `textorhq.com` | `/pledge`, `/architecture`, `/projects`, `/blog` |

`textorhq.co`, `.dev` and `.io` redirect to `textorhq.com`. The product is Millhand; its domain is `millhands.app`.

## License

Apache 2.0. See `LICENSE`.
