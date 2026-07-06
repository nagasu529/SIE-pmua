"""
SIE-PMUA Backend Configuration
FastAPI + SQLite (local) / MySQL (production)
"""

import os
from pathlib import Path
from dotenv import load_dotenv

load_dotenv()

# Environment
ENV = os.getenv("ENV", "development")
DEBUG = ENV == "development"

# Database
DATABASE_URL = os.getenv(
    "DATABASE_URL",
    "sqlite:///./sie_pmua.db"  # Local SQLite for development
)

# For production MySQL, use:
# "mysql+pymysql://user:password@host:3306/sie_pmua"

# API Configuration
API_TITLE = "SIE-PMUA API"
API_DESCRIPTION = "RDC Platform - Monitoring, Tracking & Evaluation System"
API_VERSION = "0.1.0"

# Security
SECRET_KEY = os.getenv("SECRET_KEY", "your-secret-key-change-in-production")
ALGORITHM = "HS256"
ACCESS_TOKEN_EXPIRE_MINUTES = 30

# Pagination
DEFAULT_PAGE_SIZE = 20
MAX_PAGE_SIZE = 100

# File upload
UPLOAD_DIR = Path("uploads")
UPLOAD_DIR.mkdir(exist_ok=True)
MAX_UPLOAD_SIZE = 10 * 1024 * 1024  # 10 MB

# Logging
LOG_LEVEL = os.getenv("LOG_LEVEL", "INFO")

# CORS
ALLOWED_ORIGINS = [
    "http://localhost:3000",
    "http://localhost:8501",  # Streamlit default
    "http://127.0.0.1:8501",
]

# Streamlit frontend URL (for API calls)
FRONTEND_URL = os.getenv("FRONTEND_URL", "http://localhost:8501")
