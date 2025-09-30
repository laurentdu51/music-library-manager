import pytest
from app import app

@pytest.fixture
def client():
    app.config['TESTING'] = True
    with app.test_client() as client:
        yield client

def test_index(client):
    """Test de la page d'accueil"""
    rv = client.get('/')
    assert rv.status_code == 200

def test_stats_api(client):
    """Test de l'API stats"""
    rv = client.get('/api/stats')
    assert rv.status_code == 200
    assert b'total_files' in rv.data
