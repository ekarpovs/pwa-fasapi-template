from fastapi import APIRouter

from app.schemas.example import ExampleResponse

router = APIRouter(prefix="/example", tags=["example"])


@router.get("/", response_model=ExampleResponse)
async def example():
    return ExampleResponse(message="This is an example endpoint")
