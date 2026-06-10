from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.api.routes import auth, users, tarot, products

from contextlib import asynccontextmanager
from app.db.database import engine
from app.db.models import Base

@asynccontextmanager
async def lifespan(app: FastAPI):
    # Startup: Create tables if they don't exist
    async with engine.begin() as conn:
        await conn.run_sync(Base.metadata.create_all)
    yield
    # Shutdown logic can go here

app = FastAPI(
    title="The Tarot Guru API",
    description="Backend API for The Tarot Guru mobile application",
    version="1.0.0",
    lifespan=lifespan,
)

# CORS Middleware (important for Flutter Web if used, and general good practice)
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Include routers
app.include_router(auth.router, prefix="/api/v1/auth", tags=["auth"])
app.include_router(users.router, prefix="/api/v1/users", tags=["users"])
app.include_router(tarot.router, prefix="/api/v1/tarot", tags=["tarot"])
app.include_router(products.router, prefix="/api/v1/products", tags=["products"])

@app.get("/")
async def root():
    return {"message": "Welcome to The Tarot Guru API"}
