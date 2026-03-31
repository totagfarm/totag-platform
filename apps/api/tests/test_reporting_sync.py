from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)


def test_sync_batch():
    login = client.post('/api/v1/auth/login', json={'email':'reporter.d10@clispconnect.lr','password':'ChangeMe123!'})
    token = login.json()['access_token']
    payload = [{
        'community_id': 1,
        'week_of': '2026-W13',
        'project_updates': 'Bridge repair progressed',
        'security_incidents': 'None',
        'disaster_incidents': 'Minor flooding',
        'public_health_trends': 'Malaria cases down',
        'infrastructure_needs': 'Road grading',
        'severity_score': 2
    }]
    r = client.post('/api/v1/reports/sync/batch', json=payload, headers={'Authorization': f'Bearer {token}'})
    assert r.status_code == 200
    assert r.json()['synced'] == 1
