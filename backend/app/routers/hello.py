from fastapi import APIRouter

from app.schemas.hello import HelloResponse, HelloUpdateRequest
from app.services.hello import get_hello_message, set_hello_message

router = APIRouter(prefix="/hello", tags=["hello"])


@router.get("/", response_model=HelloResponse)
async def hello():
    return HelloResponse(message=get_hello_message())


@router.post("/", response_model=HelloResponse)
async def update_hello(payload: HelloUpdateRequest):
    new_message = set_hello_message(payload.message)
    return HelloResponse(message=new_message)
