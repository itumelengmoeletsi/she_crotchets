from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session

from app.database.database import get_db
from backend.app.schemas.project_log_schema import (ProjectLogCreate, ProjectLogResponse, ProjectLogUpdate)
from app.services import project_log_service
from app.models.users import User
from app.api.deps import get_current_user

router = APIRouter(
    prefix="/project_log",
    tags=["Projects"]
)

# create the log
@router.post("/", response_model=ProjectLogResponse, status_code=201)
def create_project_log(
    project_log: ProjectLogCreate,
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user),
):
    """Create a project log"""

    try:
        return project_log_service.create_project_log(
            db=db,
            log_data=project_log,
            user_id=current_user.id
        )
    except ValueError as e:
        raise HTTPException(status_code=status.HTTP_400_BAD_REQUEST, detail=str(e))

@router.patch("/{project_log_id}", response_model=ProjectLogResponse, status_code=200)
def update_project_log(
    project_log_id: int,
    log: ProjectLogUpdate,
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user)
):
    """Update a project log"""

    try:
        return project_log_service.update_project_log(
            db=db,
            project_log_id=project_log_id,
            log_data=log,
            user_id=current_user.id,
        )
    except ValueError as e:
        raise HTTPException(status_code=status.HTTP_401_UNAUTHORIZED, detail=(e))
