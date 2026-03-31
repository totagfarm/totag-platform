# Final Deployment Instructions

1. Provision infrastructure (VMs/Kubernetes, managed PostgreSQL/PostGIS, Redis, S3).
2. Set environment variables from `.env.example` with secure secrets.
3. Run DB migration `db/migrations/001_initial_schema.sql`.
4. Run seeds `db/seeds/001_core_seed.sql` + `db/seeds/002_pilot_district10.sql`.
5. Deploy API and web containers.
6. Configure TLS and DNS for public and admin domains.
7. Enable scheduled jobs for weekly reminders and monthly summaries.
8. Validate health checks and smoke tests.
