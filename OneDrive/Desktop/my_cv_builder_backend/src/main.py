from fastapi import FastAPI

from .database import Base, engine
from .routers import auth

# Create tables (use Alembic in production!)
Base.metadata.create_all(bind=engine)

app = FastAPI(title="Email Verification API", version="0.1")

app.include_router(auth.router, prefix="/api")



@app.get("/")
def read_root():
    return {"message": "Email verification API is running"}