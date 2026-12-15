from fastapi.testclient import TestClient
from main import app

client = TestClient(app)


def test_app_boots_and_serves_docs():
    response = client.get("/docs")
    assert response.status_code == 200