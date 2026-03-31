from fastapi import APIRouter, Depends
from pydantic import BaseModel
from ..core.rbac import require_permission

router = APIRouter()
REPORTS: list[dict] = []

class WeeklyReport(BaseModel):
    community_id: int
    week_of: str
    project_updates: str
    security_incidents: str
    disaster_incidents: str
    public_health_trends: str
    infrastructure_needs: str
    severity_score: int = 1

@router.post('/weekly', dependencies=[Depends(require_permission('submit_report'))])
def submit_report(payload: WeeklyReport):
    obj = payload.model_dump()
    obj['id'] = len(REPORTS) + 1
    REPORTS.append(obj)
    return obj

@router.post('/sync/batch', dependencies=[Depends(require_permission('submit_report'))])
def sync_batch(payload: list[WeeklyReport]):
    inserted = []
    for item in payload:
        obj = item.model_dump()
        obj['id'] = len(REPORTS) + 1
        REPORTS.append(obj)
        inserted.append(obj)
    return {"synced": len(inserted), "items": inserted}
