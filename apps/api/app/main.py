from fastapi import FastAPI
from .routers import auth, registry, leadership, training, reports, dashboard, helpdesk

app = FastAPI(title="CLISPConnect API", version="1.0.0")

app.include_router(auth.router, prefix="/api/v1/auth", tags=["auth"])
app.include_router(registry.router, prefix="/api/v1/registry", tags=["registry"])
app.include_router(leadership.router, prefix="/api/v1/leadership", tags=["leadership"])
app.include_router(training.router, prefix="/api/v1/training", tags=["training"])
app.include_router(reports.router, prefix="/api/v1/reports", tags=["reports"])
app.include_router(dashboard.router, prefix="/api/v1/dashboard", tags=["dashboard"])
app.include_router(helpdesk.router, prefix="/api/v1/helpdesk", tags=["helpdesk"])

@app.get("/health")
def health():
    return {"status": "ok", "service": "clispconnect-api"}
