from pydantic import BaseModel


class HelloResponse(BaseModel):
    message: str


class HelloUpdateRequest(BaseModel):
    message: str
