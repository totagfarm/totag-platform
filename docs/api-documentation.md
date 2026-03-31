# API Documentation

Primary OpenAPI endpoint: `/api/openapi.json`.
Interactive docs: `/api/docs`.

## Core Endpoints
- `POST /api/v1/auth/login`
- `GET /api/v1/registry/communities`
- `POST /api/v1/registry/communities`
- `POST /api/v1/leadership/assignments`
- `POST /api/v1/verification/requests`
- `POST /api/v1/training/sessions`
- `POST /api/v1/reports/weekly`
- `POST /api/v1/reports/sync/batch`
- `GET /api/v1/dashboard/overview`
- `POST /api/v1/helpdesk/tickets`

## RBAC
Role claims are embedded in JWT and checked per route.
