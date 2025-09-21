"""
Test Configuration for TastyIgniter Testing
Tharaka's Testing Framework Configuration
"""

import os
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

class TestConfig:
    """Configuration class for TastyIgniter testing"""
    
    # Base URLs
    BASE_URL = os.getenv('TASTYIGNITER_BASE_URL', 'http://localhost:8000')
    ADMIN_URL = f"{BASE_URL}/admin"
    API_URL = f"{BASE_URL}/api"
    
    # Test Credentials
    ADMIN_EMAIL = os.getenv('ADMIN_EMAIL', 'admin@tastyigniter.com')
    ADMIN_PASSWORD = os.getenv('ADMIN_PASSWORD', 'admin123')
    CUSTOMER_EMAIL = os.getenv('CUSTOMER_EMAIL', 'customer@test.com')
    CUSTOMER_PASSWORD = os.getenv('CUSTOMER_PASSWORD', 'customer123')
    
    # Database Configuration
    DB_HOST = os.getenv('DB_HOST', 'localhost')
    DB_PORT = os.getenv('DB_PORT', '3306')
    DB_NAME = os.getenv('DB_NAME', 'tastyigniter')
    DB_USER = os.getenv('DB_USER', 'root')
    DB_PASSWORD = os.getenv('DB_PASSWORD', '')
    
    # Test Data
    TEST_MENU_ITEM = {
        'name': 'Test Pizza',
        'description': 'A delicious test pizza',
        'price': 15.99,
        'category': 'Main Course'
    }
    
    TEST_CUSTOMER = {
        'first_name': 'Test',
        'last_name': 'Customer',
        'email': 'testcustomer@example.com',
        'password': 'testpass123',
        'phone': '+1234567890'
    }
    
    # Security Test Payloads
    SQL_INJECTION_PAYLOADS = [
        "' OR '1'='1",
        "'; DROP TABLE users; --",
        "' UNION SELECT * FROM users --",
        "admin'--",
        "' OR 1=1 --"
    ]
    
    XSS_PAYLOADS = [
        "<script>alert('XSS')</script>",
        "javascript:alert('XSS')",
        "<img src=x onerror=alert('XSS')>",
        "<svg onload=alert('XSS')>",
        "';alert('XSS');//"
    ]
    
    # Performance Test Configuration
    LOAD_TEST_USERS = 50
    LOAD_TEST_DURATION = 60  # seconds
    RESPONSE_TIME_THRESHOLD = 3  # seconds
    
    # Browser Configuration for Selenium
    BROWSER_OPTIONS = {
        'headless': True,
        'window_size': (1920, 1080),
        'user_agent': 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36'
    }
