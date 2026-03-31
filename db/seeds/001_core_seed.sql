INSERT INTO roles(name) VALUES
('super_admin'),('mia_national_admin'),('clef_national_admin'),('county_coordinator'),('district_coordinator'),('registry_officer'),('community_desk_officer'),('trainer'),('community_leader'),('community_secretary'),('public_visitor'),('donor_observer');

INSERT INTO report_categories(code,label) VALUES
('project_updates','Local Project Updates'),
('security_incidents','Security Incidents'),
('disaster_incidents','Disaster Incidents'),
('health_trends','Public Health Trends'),
('infrastructure_needs','Infrastructure Needs');

INSERT INTO counties(name, code) VALUES
('Bomi','BM'),('Bong','BG'),('Gbarpolu','GB'),('Grand Bassa','GBA'),('Grand Cape Mount','GCM'),
('Grand Gedeh','GGD'),('Grand Kru','GKR'),('Lofa','LF'),('Margibi','MG'),('Maryland','MY'),
('Montserrado','MSR'),('Nimba','NB'),('River Cess','RC'),('River Gee','RG'),('Sinoe','SN');
