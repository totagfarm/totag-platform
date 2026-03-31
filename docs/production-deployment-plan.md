# Production Deployment Plan

## Environments
- Staging (`staging.clispconnect.lr`)
- Production (`clispconnect.gov.lr`)

## Stack
- Nginx reverse proxy + Let's Encrypt TLS
- FastAPI API containers
- React static build served via Nginx
- PostgreSQL 16 + PostGIS
- Redis workers
- MinIO/S3 object storage

## Operations
- Daily DB backups + weekly restore validation
- Log aggregation (Loki/ELK optional)
- Uptime checks and alerting
- Disaster recovery RTO 8h, RPO 1h
