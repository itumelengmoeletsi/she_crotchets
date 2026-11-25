from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.database.database import engine, Base

# import routers
from backend.app.api.routes import user_routes
from backend.app.api.routes import project_routes

app = FastAPI(title = "She Crochets API", version = "1.0.0")

# Create Tables
Base.metadata.create_all(bind=engine)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"], # adjust for deployment
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/")
def read_root():
    return{
        "message": "She Crochets API is running",
        "version": "1.0.0",
        "available_routes": [
            "/users",
            "/projects"
        ]
    }

# Register routes
API_PREFIX = "/api"

app.include_router(user_routes.router, prefix=API_PREFIX)
app.include_router(project_routes.router, prefix=API_PREFIX)
