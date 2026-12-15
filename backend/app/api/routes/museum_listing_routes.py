from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session

from app.database.database import get_db
from app.schemas.museum_listing_schema import (MuseumListingCreate, MuseumListingUpdate, MuseumListingResponse)
from app.services import museum_listing_service
from app.models.users import User
from app.api.deps import get_current_user

router = APIRouter(
    prefix="/museum-listing",
    tags=["Museum Listing"]
)

@router.post("/{project_id}", response_model=MuseumListingResponse, status_code=201)
def create_museum_listing(
    project_id: int,
    listing: MuseumListingCreate,
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user),
):
    """Create a museum listing"""

    try:
        return museum_listing_service.create_museum_listing(
            db=db,
            listing=listing,
            project_id=project_id,
            user_id=current_user.id
        )
    except ValueError as e:
        raise HTTPException(status_code=status.HTTP_400_BAD_REQUEST, detail=str(e))

@router.patch("/{museum_lisitng_id}", response_model=MuseumListingResponse, status_code=200)
def update_museum_listing(
    museum_listing_id: int,
    listing: MuseumListingUpdate,
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user)
):
    """Update a museum listing"""

    try:
        return museum_listing_service.update_museum_listing(
            db=db,
            listing_id=museum_listing_id,
            listing_data=listing,
            user_id=current_user.id
        )
    except ValueError as e:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail=str(e))