from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session

from app.database.database import get_db
from app.schemas.projects_schema import (ProjectCreate, ProjectResponse, ProjectUpdate)
from app.services import project_service
from app.models.users import User
from app.api.deps import get_current_user

router = APIRouter(
    prefix="/projects",
    tags=["Projects"]
)

# create the project first
@router.post("/", response_model=ProjectResponse, status_code=201)
def create_project(
    project: ProjectCreate,
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user),
):
    """Create a Project"""

    try:
        return project_service.create_project(
            db=db,
            project_data=project,
            user_id=current_user.id
        )
    except ValueError as e:
        raise HTTPException(status_code=status.HTTP_400_BAD_REQUEST, detail=str(e))

@router.patch("/{project_id}", response_model=ProjectResponse, status_code=200)
def update_project(
    project_id: int,
    project: ProjectUpdate,
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user)
):
    """Update a project"""

    try:
        return project_service.update_project(
            db=db,
            project_id=project_id,
            project_data=project,
            user_id=current_user.id
        )
    except ValueError as e:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail=str(e))
