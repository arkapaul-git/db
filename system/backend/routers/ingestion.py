from fastapi import APIRouter, HTTPException
from ..models.schemas import DataIngestionRequest, DataIngestionResponse
from ..services.privacy_pipeline import PrivacyPipeline

router = APIRouter(prefix="/api/data", tags=["Data Ingestion & Processing"])

@router.post("/submit", response_model=DataIngestionResponse)
def submit_data(request: DataIngestionRequest):
    """Takes data through the UI and processes it through Compliant or Violating privacy rules."""
    try:
        response = PrivacyPipeline.process_submission(request)
        return response
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
