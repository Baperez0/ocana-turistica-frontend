from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.config import settings

app = FastAPI(
    title="Ocana Turistica API",
    description="Backend API para aplicación de turismo",
    version="1.0.0",
    docs_url="/docs",
    redoc_url="/redoc"
)

# CORS Configuration
app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.CORS_ORIGINS,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/health")
async def health_check():
    return {
        "status": "UP",
        "message": "Ocana Turistica API is running"
    }

@app.get("/")
async def root():
    return {
        "message": "Welcome to Ocana Turistica API",
        "docs": "/docs"
    }

