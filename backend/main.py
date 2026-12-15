from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.database.database import engine, Base

# import routers
from backend.app.api.routes import user_routes
from backend.app.api.routes import project_routes
from backend.app.api.routes import project_log_routes
from backend.app.api.routes import marketplace_listing_routes
from backend.app.api.routes import museum_listing_routes
from backend.app.api.routes import yarn_stash_routes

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
            "/projects",
            "/project_log",
            "/marketplace_listing",
            "/museum_listings",
            "/yarn_stash",
        ]
    }

# Register routes
API_PREFIX = "/api"

app.include_router(user_routes.router, prefix=API_PREFIX)
app.include_router(project_routes.router, prefix=API_PREFIX)
app.include_router(project_log_routes.router, prefix=API_PREFIX)
app.include_router(marketplace_listing_routes.router, prefix=API_PREFIX)
app.include_router(museum_listing_routes.router, prefix=API_PREFIX)
app.include_router(yarn_stash_routes.router, prefix=API_PREFIX)
