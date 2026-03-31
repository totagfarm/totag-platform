from fastapi import APIRouter, Depends
from pydantic import BaseModel
from ..core.rbac import require_permission

router = APIRouter()
ASSIGNMENTS: list[dict] = []

class LeadershipAssignment(BaseModel):
    community_id: int
    position: str
    leader_name: str
    gender: str
    youth_rep: bool = False
    pwd_rep: bool = False

@router.post('/assignments', dependencies=[Depends(require_permission('registry'))])
def create_assignment(payload: LeadershipAssignment):
    obj = payload.model_dump()
    obj['id'] = len(ASSIGNMENTS) + 1
    ASSIGNMENTS.append(obj)
    return obj
