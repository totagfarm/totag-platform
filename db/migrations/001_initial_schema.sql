CREATE EXTENSION IF NOT EXISTS postgis;

CREATE TABLE roles (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE permissions (
  id SERIAL PRIMARY KEY,
  code VARCHAR(100) UNIQUE NOT NULL,
  description TEXT,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE role_permissions (
  role_id INT REFERENCES roles(id),
  permission_id INT REFERENCES permissions(id),
  PRIMARY KEY (role_id, permission_id)
);

CREATE TABLE users (
  id UUID PRIMARY KEY,
  full_name VARCHAR(200) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash TEXT NOT NULL,
  role_id INT REFERENCES roles(id),
  phone VARCHAR(50),
  county_id INT,
  district_id INT,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE counties (
  id SERIAL PRIMARY KEY,
  name VARCHAR(120) UNIQUE NOT NULL,
  code VARCHAR(20) UNIQUE,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE districts (
  id SERIAL PRIMARY KEY,
  county_id INT REFERENCES counties(id),
  name VARCHAR(120) NOT NULL,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE clans (
  id SERIAL PRIMARY KEY,
  district_id INT REFERENCES districts(id),
  name VARCHAR(120) NOT NULL,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE chiefdoms (
  id SERIAL PRIMARY KEY,
  district_id INT REFERENCES districts(id),
  name VARCHAR(120) NOT NULL,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE communities (
  id SERIAL PRIMARY KEY,
  county_id INT REFERENCES counties(id),
  district_id INT REFERENCES districts(id),
  clan_id INT REFERENCES clans(id),
  chiefdom_id INT REFERENCES chiefdoms(id),
  name VARCHAR(160) NOT NULL,
  population_estimate INT,
  women_rep_rate NUMERIC(5,2),
  youth_rep_rate NUMERIC(5,2),
  pwd_rep_rate NUMERIC(5,2),
  publication_status VARCHAR(30) DEFAULT 'draft',
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE community_geometries (
  id SERIAL PRIMARY KEY,
  community_id INT REFERENCES communities(id),
  center_point geometry(Point, 4326),
  boundary geometry(MultiPolygon, 4326),
  geojson JSONB,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE leadership_positions (
  id SERIAL PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  inclusion_category VARCHAR(60),
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE leader_profiles (
  id SERIAL PRIMARY KEY,
  full_name VARCHAR(200) NOT NULL,
  gender VARCHAR(40),
  date_of_birth DATE,
  phone VARCHAR(50),
  is_pwd BOOLEAN DEFAULT false,
  is_youth BOOLEAN DEFAULT false,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE leadership_assignments (
  id SERIAL PRIMARY KEY,
  community_id INT REFERENCES communities(id),
  position_id INT REFERENCES leadership_positions(id),
  leader_profile_id INT REFERENCES leader_profiles(id),
  term_start DATE,
  term_end DATE,
  succession_notes TEXT,
  dispute_status VARCHAR(60) DEFAULT 'none',
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE verification_requests (
  id SERIAL PRIMARY KEY,
  community_id INT REFERENCES communities(id),
  submitted_by UUID REFERENCES users(id),
  request_type VARCHAR(80),
  notes TEXT,
  status VARCHAR(30) DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE approval_records (
  id SERIAL PRIMARY KEY,
  verification_request_id INT REFERENCES verification_requests(id),
  approved_by UUID REFERENCES users(id),
  decision VARCHAR(30),
  decision_notes TEXT,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE certification_records (
  id SERIAL PRIMARY KEY,
  community_id INT REFERENCES communities(id),
  certificate_number VARCHAR(100) UNIQUE,
  issued_by UUID REFERENCES users(id),
  issued_at TIMESTAMP,
  document_url TEXT,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE training_programs (
  id SERIAL PRIMARY KEY,
  title VARCHAR(200) NOT NULL,
  competency_framework VARCHAR(255),
  description TEXT,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE training_modules (
  id SERIAL PRIMARY KEY,
  training_program_id INT REFERENCES training_programs(id),
  title VARCHAR(200),
  order_index INT,
  materials_url TEXT,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE training_sessions (
  id SERIAL PRIMARY KEY,
  training_program_id INT REFERENCES training_programs(id),
  county_id INT REFERENCES counties(id),
  district_id INT REFERENCES districts(id),
  starts_at TIMESTAMP,
  ends_at TIMESTAMP,
  trainer_id UUID REFERENCES users(id),
  status VARCHAR(30) DEFAULT 'scheduled',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE enrollments (
  id SERIAL PRIMARY KEY,
  training_session_id INT REFERENCES training_sessions(id),
  leader_profile_id INT REFERENCES leader_profiles(id),
  status VARCHAR(30) DEFAULT 'enrolled',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE attendance_records (
  id SERIAL PRIMARY KEY,
  enrollment_id INT REFERENCES enrollments(id),
  attended BOOLEAN DEFAULT false,
  attendance_date DATE,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE assessment_records (
  id SERIAL PRIMARY KEY,
  enrollment_id INT REFERENCES enrollments(id),
  score NUMERIC(5,2),
  passed BOOLEAN,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE training_certificates (
  id SERIAL PRIMARY KEY,
  enrollment_id INT REFERENCES enrollments(id),
  certificate_number VARCHAR(100),
  issued_at TIMESTAMP,
  document_url TEXT,
  status VARCHAR(30) DEFAULT 'issued',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE report_categories (
  id SERIAL PRIMARY KEY,
  code VARCHAR(100) UNIQUE,
  label VARCHAR(120),
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE weekly_reports (
  id SERIAL PRIMARY KEY,
  community_id INT REFERENCES communities(id),
  submitted_by UUID REFERENCES users(id),
  week_start DATE,
  week_end DATE,
  severity_score INT DEFAULT 1,
  priority_score INT DEFAULT 1,
  escalation_flag BOOLEAN DEFAULT false,
  sync_status VARCHAR(30) DEFAULT 'synced',
  status VARCHAR(30) DEFAULT 'submitted',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE project_updates (
  id SERIAL PRIMARY KEY,
  weekly_report_id INT REFERENCES weekly_reports(id),
  narrative TEXT,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE security_incidents (
  id SERIAL PRIMARY KEY,
  weekly_report_id INT REFERENCES weekly_reports(id),
  narrative TEXT,
  incident_level VARCHAR(60),
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE disaster_incidents (
  id SERIAL PRIMARY KEY,
  weekly_report_id INT REFERENCES weekly_reports(id),
  narrative TEXT,
  disaster_type VARCHAR(80),
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE health_trends (
  id SERIAL PRIMARY KEY,
  weekly_report_id INT REFERENCES weekly_reports(id),
  narrative TEXT,
  trend_level VARCHAR(60),
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE infrastructure_needs (
  id SERIAL PRIMARY KEY,
  weekly_report_id INT REFERENCES weekly_reports(id),
  narrative TEXT,
  priority_level VARCHAR(60),
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE attachments (
  id SERIAL PRIMARY KEY,
  weekly_report_id INT REFERENCES weekly_reports(id),
  file_name VARCHAR(255),
  mime_type VARCHAR(100),
  object_key TEXT,
  latitude NUMERIC(10,6),
  longitude NUMERIC(10,6),
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE notifications (
  id SERIAL PRIMARY KEY,
  user_id UUID REFERENCES users(id),
  channel VARCHAR(40),
  message TEXT,
  delivered BOOLEAN DEFAULT false,
  status VARCHAR(30) DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE helpdesk_tickets (
  id SERIAL PRIMARY KEY,
  community_id INT REFERENCES communities(id),
  opened_by UUID REFERENCES users(id),
  assigned_to UUID REFERENCES users(id),
  category VARCHAR(80),
  description TEXT,
  sla_due_at TIMESTAMP,
  status VARCHAR(30) DEFAULT 'open',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE dashboard_snapshots (
  id SERIAL PRIMARY KEY,
  scope VARCHAR(40),
  scope_ref VARCHAR(120),
  metrics JSONB,
  generated_at TIMESTAMP DEFAULT now(),
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE system_settings (
  id SERIAL PRIMARY KEY,
  key VARCHAR(150) UNIQUE,
  value JSONB,
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE partner_organizations (
  id SERIAL PRIMARY KEY,
  name VARCHAR(200),
  org_type VARCHAR(80),
  contact_email VARCHAR(255),
  status VARCHAR(30) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE audit_logs (
  id BIGSERIAL PRIMARY KEY,
  actor_user_id UUID,
  action VARCHAR(200),
  entity_type VARCHAR(80),
  entity_id VARCHAR(120),
  metadata JSONB,
  occurred_at TIMESTAMP DEFAULT now(),
  status VARCHAR(30) DEFAULT 'logged',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);

CREATE TABLE activity_logs (
  id BIGSERIAL PRIMARY KEY,
  user_id UUID,
  activity TEXT,
  context JSONB,
  status VARCHAR(30) DEFAULT 'logged',
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  created_by VARCHAR(255)
);
