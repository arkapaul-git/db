import os
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles
from fastapi.responses import FileResponse

from .core.config import settings
from .routers import api_v1, tables_explorer, ground_truth, database

app = FastAPI(
    title="GrandPlaza Resort, Theme Parks & Omni-Mall Platform",
    version="3.0.0",
    description="Official Enterprise Hospitality, Entertainment & Omni-Channel Retail Commerce Application"
)

# Enable CORS for external access
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Mount Business & Exploration Routers
app.include_router(api_v1.router)
app.include_router(tables_explorer.router)
app.include_router(ground_truth.router)
app.include_router(database.router)

# Mount Frontend static files
FRONTEND_DIR = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "frontend")

if os.path.exists(FRONTEND_DIR):
    app.mount("/static", StaticFiles(directory=FRONTEND_DIR), name="static")

    @app.get("/")
    def serve_frontend_index():
        index_file = os.path.join(FRONTEND_DIR, "index.html")
        return FileResponse(index_file)

@app.get("/health")
def healthcheck():
    return {
        "system": "GrandPlaza Resorts, Theme Parks & Omni-Mall",
        "version": "3.0.0",
        "status": "online",
        "database": settings.DB_NAME
    }
