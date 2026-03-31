from fastapi import Depends, HTTPException
from fastapi.security import HTTPBearer, HTTPAuthorizationCredentials
from jose import jwt, JWTError
from .security import SECRET_KEY, ALGORITHM

security = HTTPBearer()

ROLE_PERMISSIONS = {
    "super_admin": {"*"},
    "mia_national_admin": {"verify", "approve", "dashboard", "export"},
    "clef_national_admin": {"registry", "dashboard", "training"},
    "district_coordinator": {"registry", "reports", "helpdesk"},
    "community_secretary": {"submit_report"},
    "public": {"public_registry"},
}


def require_permission(permission: str):
    def checker(credentials: HTTPAuthorizationCredentials = Depends(security)):
        try:
            payload = jwt.decode(credentials.credentials, SECRET_KEY, algorithms=[ALGORITHM])
        except JWTError as exc:
            raise HTTPException(status_code=401, detail="Invalid token") from exc
        role = payload.get("role", "public")
        perms = ROLE_PERMISSIONS.get(role, set())
        if "*" in perms or permission in perms:
            return payload
        raise HTTPException(status_code=403, detail="Insufficient permissions")

    return checker
