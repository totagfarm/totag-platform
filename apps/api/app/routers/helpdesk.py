from fastapi import APIRouter, Depends
from pydantic import BaseModel
from ..core.rbac import require_permission

router = APIRouter()
TICKETS: list[dict] = []

class Ticket(BaseModel):
    community_id: int
    issue_type: str
    description: str
    priority: str = "medium"

@router.post('/tickets', dependencies=[Depends(require_permission('helpdesk'))])
def create_ticket(payload: Ticket):
    obj = payload.model_dump()
    obj['id'] = len(TICKETS) + 1
    obj['status'] = 'open'
    TICKETS.append(obj)
    return obj
