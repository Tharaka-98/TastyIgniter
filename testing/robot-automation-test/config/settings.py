# -*- coding: utf-8 -*-
"""
TastyIgniter Robot Framework Test Configuration
"""

import os
from pathlib import Path

# Base paths
BASE_DIR = Path(__file__).parent.parent
PROJECT_ROOT = BASE_DIR.parent

# Application settings
APP_URL = os.getenv('APP_URL', 'http://localhost:8000')
ADMIN_URL = f"{APP_URL}/admin"
API_URL = f"{APP_URL}/api"

# Browser settings
BROWSER = os.getenv('BROWSER', 'chrome')
HEADLESS = os.getenv('HEADLESS', 'false').lower() == 'true'
WINDOW_WIDTH = int(os.getenv('WINDOW_WIDTH', '1920'))
WINDOW_HEIGHT = int(os.getenv('WINDOW_HEIGHT', '1080'))

# Test data settings
TEST_DATA_DIR = BASE_DIR / 'data'
SCREENSHOTS_DIR = BASE_DIR / 'screenshots'
REPORTS_DIR = BASE_DIR / 'reports'

# Timeouts (in seconds)
DEFAULT_TIMEOUT = 10
LONG_TIMEOUT = 30
SHORT_TIMEOUT = 5

# Test user credentials
TEST_USER_EMAIL = 'test@example.com'
TEST_USER_PASSWORD = 'password123'
TEST_USER_NAME = 'Test User'

ADMIN_EMAIL = 'admin@example.com'
ADMIN_PASSWORD = 'admin123'

# Database settings
DB_HOST = os.getenv('DB_HOST', 'localhost')
DB_PORT = os.getenv('DB_PORT', '3306')
DB_NAME = os.getenv('DB_DATABASE', 'tastyigniter')
DB_USER = os.getenv('DB_USERNAME', 'root')
DB_PASSWORD = os.getenv('DB_PASSWORD', '')

# Create directories if they don't exist
for directory in [TEST_DATA_DIR, SCREENSHOTS_DIR, REPORTS_DIR]:
    directory.mkdir(exist_ok=True)
