from pydantic import BaseModel, EmailStr
from datetime import datetime
from typing import Optional


# User schemas
class UserBase(BaseModel):
    username: str
    email: EmailStr


class UserCreate(UserBase):
    pass


class User(UserBase):
    id: int
    created_at: datetime

    class Config:
        from_attributes = True


# Calculation schemas
class CalculationBase(BaseModel):
    operation: str
    operand_a: float
    operand_b: float
    result: float
    user_id: int


class CalculationCreate(CalculationBase):
    pass


class CalculationUpdate(BaseModel):
    operation: Optional[str] = None
    operand_a: Optional[float] = None
    operand_b: Optional[float] = None
    result: Optional[float] = None


class Calculation(CalculationBase):
    id: int
    timestamp: datetime

    class Config:
        from_attributes = True
