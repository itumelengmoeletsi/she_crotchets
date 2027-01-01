from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session 

from app.database.database import get_db
from app.schemas.user_schema import UserResponse, UserUpdate, UserCreate
from app.models.users import User
from app.api.deps import get_current_user
from app.services.user_service import update_user, create_user

router = APIRouter(
    prefix="/users",
    tags=["Users"]
)

@router.post("/", response_model=UserResponse)
def register_user(
    user_data: UserCreate,
    db: Session = Depends(get_db),
):
    """
    Create a new user account. Public route (no JWT required)
    """
    return create_user(db=db, user_data=user_data)

@router.get("/me", response_model=UserResponse)
def get_my_profile(current_user: User = Depends(get_current_user)):
    """
    Returns the profile of the currently logged-in user.
    Note: This is private and cannot be seen without a JWT
    """
    
    return current_user

@router.patch("/me", response_model=UserResponse)
def update_my_profile(
    user_data: UserUpdate,
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user)
):
    """
    Allows the currently logged-in user to update their own profile
    """
    return update_user(db=db, user_id=current_user.id, user_data=user_data)
