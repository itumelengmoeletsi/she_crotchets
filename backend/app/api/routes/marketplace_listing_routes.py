from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session

from app.database.database import get_db
from app.schemas.marketplace_listing_schema import (MarketplaceListingCreate, MarketplaceListingUpdate, MarketplaceListingResponse)
from app.services import market_place_listing_service
from app.models.users import User
from app.api.deps import get_current_user

router = APIRouter(
    prefix="/marketplace-listings",
    tags=["Marketplace Listings"]
)

@router.post("/museum_listing", response_model=MarketplaceListingResponse, status_code=201)
def create_listing(
    museum_listing_id: int,
    list_item: MarketplaceListingCreate,
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user),
):
    """Create a Project"""

    try:
        return market_place_listing_service.create_marketplace_listing(
            db=db,
            list_item=list_item,
            user_id=current_user.id
        )
    except ValueError as e:
        raise HTTPException(status_code=status.HTTP_400_BAD_REQUEST, detail=str(e))

@router.patch("/{marketplace_listing_id}", response_model=MarketplaceListingResponse, status_code=200)
def update_lisitng(
    marketplace_listing_id: int,
    list_item: MarketplaceListingUpdate,
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user)
):
    """Update listing"""

    try:
        return market_place_listing_service.update_marketplace_listing(
            db=db,
            marketplace_id=marketplace_listing_id,
            list_item=list_item,
            user_id=current_user.id,
        )
    except ValueError as e:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail=str(e))
