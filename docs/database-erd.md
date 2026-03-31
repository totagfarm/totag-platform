# Database Schema / ERD

```mermaid
erDiagram
  counties ||--o{ districts : contains
  districts ||--o{ clans : groups
  districts ||--o{ chiefdoms : has
  counties ||--o{ communities : covers
  districts ||--o{ communities : includes
  communities ||--o| community_geometries : mapped_by
  communities ||--o{ leadership_assignments : has
  leader_profiles ||--o{ leadership_assignments : assigned
  leadership_positions ||--o{ leadership_assignments : role
  communities ||--o{ weekly_reports : submits
  weekly_reports ||--o{ project_updates : includes
  weekly_reports ||--o{ security_incidents : includes
  weekly_reports ||--o{ disaster_incidents : includes
  weekly_reports ||--o{ health_trends : includes
  weekly_reports ||--o{ infrastructure_needs : includes
  weekly_reports ||--o{ attachments : has
  training_programs ||--o{ training_modules : has
  training_programs ||--o{ training_sessions : schedules
  training_sessions ||--o{ enrollments : has
  enrollments ||--o{ attendance_records : tracks
  enrollments ||--o{ assessment_records : evaluates
  enrollments ||--o{ training_certificates : awards
  communities ||--o{ helpdesk_tickets : raises
```

See SQL DDL at `db/migrations/001_initial_schema.sql`.
