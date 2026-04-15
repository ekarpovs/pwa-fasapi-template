from fastapi import FastAPI

from app.routers import example, hello

app = FastAPI()
app.include_router(example.router)
app.include_router(hello.router)


@app.get("/health")
async def health():
    return {"status": "ok"}
