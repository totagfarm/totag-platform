# Public Preview Deployment Options

This repository now includes deployment templates for **Render**, **Railway**, **Fly.io**, and **Kubernetes**.

## Option A — Render (fastest for public preview URL)
1. Push repo to GitHub.
2. In Render Dashboard: **New +** → **Blueprint** → select repo.
3. Render detects `render.yaml` and provisions:
   - `clispconnect-api` (Docker web service)
   - `clispconnect-web` (Docker web service)
   - `clispconnect-db` (PostgreSQL)
4. Set env vars (`JWT_SECRET`, `DATABASE_URL`, `REDIS_URL`).
5. Preview URL examples:
   - `https://clispconnect-web.onrender.com`
   - `https://clispconnect-api.onrender.com/docs`

## Option B — Railway
1. Import repo to Railway.
2. Use `railway.toml` for API deployment.
3. Add PostgreSQL + Redis plugins.
4. Deploy web as separate service using `apps/web/Dockerfile`.

## Option C — Fly.io
1. `fly launch --config fly.toml --no-deploy`
2. `fly secrets set DATABASE_URL=... REDIS_URL=... JWT_SECRET=...`
3. `fly deploy`

## Option D — Kubernetes
1. Build/push images for web and api.
2. `kubectl apply -f deploy/k8s/namespace.yaml`
3. `kubectl apply -f deploy/k8s/api-deployment.yaml`
4. `kubectl apply -f deploy/k8s/web-deployment.yaml`
5. `kubectl apply -f deploy/k8s/ingress.yaml`

## Notes
- For near-immediate preview URL with minimal ops overhead, use **Render Blueprint**.
- Kubernetes manifests assume cert-manager and ingress controller already installed.
