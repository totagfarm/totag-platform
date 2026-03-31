from fastapi import APIRouter, Depends
from ..core.rbac import require_permission
from .registry import COMMUNITIES
from .reports import REPORTS
from .leadership import ASSIGNMENTS

router = APIRouter()

@router.get('/overview', dependencies=[Depends(require_permission('dashboard'))])
def overview():
    verified = [c for c in COMMUNITIES if c.get('status') == 'verified']
    return {
        "communities_mapped": len(COMMUNITIES),
        "communities_verified": len(verified),
        "leaders_registered": len(ASSIGNMENTS),
        "reports_submitted": len(REPORTS),
    }
