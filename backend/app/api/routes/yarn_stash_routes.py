from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session

from app.database.database import get_db
from app.schemas.yarn_stash_schema import (YarnStashCreate, YarnStashUpdate, YarnStashResponse)
from app.services import yarn_stash_service
from app.models.users import User
from app.api.deps import get_current_user

router = APIRouter(
    prefix="/yarn_stash",
    tags=["Yarn Stash"]
)

@router.post("/", response_model=YarnStashResponse, status_code=201)
def create_stash(
    stash: YarnStashCreate,
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user)
):
    """Create a stash"""

    try:
        return yarn_stash_service.create_yarn_stash(
            db=db,
            stash_data=stash,
            user_id=current_user.id
        )
    except ValueError as e:
        raise HTTPException(status_code=status.HTTP_400_BAD_REQUEST, detail=str(e))

@router.patch("/{stash_id}", response_model=YarnStashResponse, status_code=200)
def update_stash(
    stash_id: int,
    stash: YarnStashUpdate,
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user)
):
    """Update a stash"""

    try:
        return yarn_stash_service.update_yarn_stash(
            db=db,
            stash_id=stash_id,
            stash_data=stash,
            user_id=current_user.id
        )
    except ValueError as e: 
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail=str(e))
