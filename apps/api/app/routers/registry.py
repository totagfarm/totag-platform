from fastapi import APIRouter, Depends
from pydantic import BaseModel
from ..core.rbac import require_permission

router = APIRouter()
COMMUNITIES: list[dict] = []

class Community(BaseModel):
    name: str
    county: str
    district: str
    clan: str | None = None
    latitude: float
    longitude: float
    status: str = "draft"

@router.get("/communities")
def list_communities():
    return COMMUNITIES

@router.post("/communities", dependencies=[Depends(require_permission("registry"))])
def create_community(community: Community):
    record = community.model_dump()
    record["id"] = len(COMMUNITIES) + 1
    COMMUNITIES.append(record)
    return record
