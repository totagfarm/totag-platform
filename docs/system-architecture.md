# System Architecture

```mermaid
flowchart LR
  subgraph Clients
    W[Web Portal\nCLISP Public Registry Portal + Command Center]
    M[Mobile App\nCLISPConnect Field Reporter]
  end

  W --> N[Nginx TLS Gateway]
  M --> N
  N --> A[FastAPI API]
  A --> P[(PostgreSQL + PostGIS)]
  A --> R[(Redis Queue)]
  A --> S[(S3/MinIO Object Storage)]
  A --> J[Background Worker]
  J --> P
  J --> S
```

## Security
- JWT access + refresh token model.
- RBAC authorization decorators.
- Password hashing (bcrypt).
- Upload validation and MIME whitelist.
- Audit and activity logs on sensitive actions.

## Scalability
- Stateless API containers.
- Read-optimized dashboard snapshot tables.
- Async workers for exports/summaries/notifications.
