from fastapi import APIRouter, Depends
from pydantic import BaseModel
from ..core.rbac import require_permission

router = APIRouter()
SESSIONS: list[dict] = []

class TrainingSession(BaseModel):
    program: str
    module: str
    district: str
    facilitator: str
    target_participants: int

@router.post('/sessions', dependencies=[Depends(require_permission('training'))])
def create_session(payload: TrainingSession):
    obj = payload.model_dump()
    obj['id'] = len(SESSIONS) + 1
    SESSIONS.append(obj)
    return obj
