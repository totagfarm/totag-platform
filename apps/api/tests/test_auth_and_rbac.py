from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)


def login(email: str, password: str = 'ChangeMe123!'):
    return client.post('/api/v1/auth/login', json={'email': email, 'password': password})


def test_login_success():
    r = login('mia.national@clispconnect.lr')
    assert r.status_code == 200
    assert 'access_token' in r.json()


def test_login_failure():
    r = login('mia.national@clispconnect.lr', 'badpass')
    assert r.status_code == 401


def test_community_create_requires_registry_permission():
    token = login('district10.coordinator@clispconnect.lr').json()['access_token']
    r = client.post(
        '/api/v1/registry/communities',
        json={'name':'Pilot A','county':'Montserrado','district':'District #10','clan':'Central','latitude':6.3,'longitude':-10.8},
        headers={'Authorization': f'Bearer {token}'}
    )
    assert r.status_code == 200
