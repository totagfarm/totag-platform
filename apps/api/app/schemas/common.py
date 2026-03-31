from pydantic import BaseModel, Field
from datetime import datetime

class StatusModel(BaseModel):
    status: str = Field(default="active")
    created_at: datetime | None = None
    updated_at: datetime | None = None
