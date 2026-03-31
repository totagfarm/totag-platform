# CLISPConnect Platform

Production-ready monorepo for **CLISP – Community Leadership Identification and Structuring Program**.

## Monorepo Structure

- `apps/api` – FastAPI backend (RBAC, NRCL, reporting, training, helpdesk, dashboards)
- `apps/web` – React + TypeScript + Tailwind public portal + command center shell
- `apps/mobile` – Expo React Native offline-first weekly reporting app
- `db/migrations` – PostgreSQL + PostGIS schema
- `db/seeds` – Liberia pilot + national seed data
- `infra` – Docker, Nginx reverse proxy, deployment configs
- `docs` – architecture, ERD, UX system, API contracts, guides

## Quick Start (Docker)

```bash
docker compose up --build
```

Services:
- Web: `http://localhost`
- API docs: `http://localhost/api/docs`
- MinIO: `http://localhost:9001`

## Demo Accounts

See `docs/demo-accounts.md`.

## Pilot Scope

District #10, Montserrado County configured in seed data and dashboards.

## Public Preview Deployment

Deployment templates are included for Render, Railway, Fly.io, and Kubernetes.

- Render blueprint: `render.yaml`
- Railway config: `railway.toml`
- Fly config: `fly.toml`
- Kubernetes manifests: `deploy/k8s/`
- Step-by-step guide: `docs/preview-deployment-options.md`
