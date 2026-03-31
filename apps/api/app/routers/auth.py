from fastapi import APIRouter, HTTPException
from pydantic import BaseModel
from ..core.security import create_access_token

router = APIRouter()

DEMO_USERS = {
    "superadmin@clispconnect.lr": "super_admin",
    "mia.national@clispconnect.lr": "mia_national_admin",
    "clef.national@clispconnect.lr": "clef_national_admin",
    "district10.coordinator@clispconnect.lr": "district_coordinator",
    "reporter.d10@clispconnect.lr": "community_secretary",
}

class LoginRequest(BaseModel):
    email: str
    password: str

@router.post("/login")
def login(payload: LoginRequest):
    role = DEMO_USERS.get(payload.email)
    if not role or payload.password != "ChangeMe123!":
        raise HTTPException(status_code=401, detail="Invalid credentials")
    return {"access_token": create_access_token(payload.email, role), "token_type": "bearer", "role": role}
