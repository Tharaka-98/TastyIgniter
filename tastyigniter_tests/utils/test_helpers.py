"""
Test Helper Functions for TastyIgniter Testing
Tharaka's Testing Utilities
"""

import requests
import json
import time
import hashlib
import random
import string
from typing import Dict, List, Optional
from faker import Faker
from config.test_config import TestConfig

fake = Faker()

class TestHelpers:
    """Helper class for common testing operations"""

    def __init__(self):
        self.session = requests.Session()
        self.session.headers.update({
            'User-Agent': 'TastyIgniter-Test-Suite/1.0',
            'Content-Type': 'application/json'
        })

    def generate_test_data(self, data_type: str) -> Dict:
        """Generate test data for different entities"""
        if data_type == 'customer':
            return {
                'first_name': fake.first_name(),
                'last_name': fake.last_name(),
                'email': fake.email(),
                'password': self.generate_secure_password(),
                'phone': fake.phone_number(),
                'address': fake.address()
            }
        elif data_type == 'menu_item':
            return {
                'name': fake.catch_phrase(),
                'description': fake.text(max_nb_chars=200),
                'price': round(random.uniform(5.99, 49.99), 2),
                'category': random.choice(['Appetizer', 'Main Course', 'Dessert', 'Beverage']),
                'availability': True
            }
        elif data_type == 'reservation':
            return {
                'customer_name': fake.name(),
                'email': fake.email(),
                'phone': fake.phone_number(),
                'date': fake.date_between(start_date='today', end_date='+30d').strftime('%Y-%m-%d'),
                'time': fake.time(),
                'guests': random.randint(1, 8),
                'special_requests': fake.text(max_nb_chars=100)
            }
        return {}

    def generate_secure_password(self, length: int = 12) -> str:
        """Generate a secure password for testing"""
        characters = string.ascii_letters + string.digits + "!@#$%^&*"
        return ''.join(random.choice(characters) for _ in range(length))

    def hash_password(self, password: str) -> str:
        """Hash password using SHA-256 (for testing purposes)"""
        return hashlib.sha256(password.encode()).hexdigest()

    def make_request(self, method: str, url: str, data: Optional[Dict] = None,
                    headers: Optional[Dict] = None) -> requests.Response:
        """Make HTTP request with error handling"""
        try:
            if headers:
                self.session.headers.update(headers)

            if method.upper() == 'GET':
                response = self.session.get(url, params=data)
            elif method.upper() == 'POST':
                response = self.session.post(url, json=data)
            elif method.upper() == 'PUT':
                response = self.session.put(url, json=data)
            elif method.upper() == 'DELETE':
                response = self.session.delete(url)
            elif method.upper() == 'PATCH':
                response = self.session.patch(url, json=data)
            else:
                raise ValueError(f"Unsupported HTTP method: {method}")

            return response
        except requests.exceptions.RequestException as e:
            print(f"Request failed: {e}")
            raise

    def login_user(self, email: str, password: str, is_admin: bool = False) -> Optional[str]:
        """Login user and return session token"""
        login_url = f"{TestConfig.ADMIN_URL}/login" if is_admin else f"{TestConfig.BASE_URL}/login"

        login_data = {
            'email': email,
            'password': password
        }

        response = self.make_request('POST', login_url, login_data)

        if response.status_code == 200:
            # Extract token from response (implementation depends on TastyIgniter's auth system)
            try:
                data = response.json()
                return data.get('token') or data.get('access_token')
            except:
                # If no JSON response, check for session cookie
                return response.cookies.get('session_token')

        return None

    def validate_response_structure(self, response: requests.Response,
                                  expected_fields: List[str]) -> bool:
        """Validate that response contains expected fields"""
        try:
            data = response.json()
            return all(field in data for field in expected_fields)
        except:
            return False

    def measure_response_time(self, func, *args, **kwargs) -> tuple:
        """Measure execution time of a function"""
        start_time = time.time()
        result = func(*args, **kwargs)
        end_time = time.time()
        execution_time = end_time - start_time
        return result, execution_time

    def generate_sql_injection_payloads(self) -> List[str]:
        """Generate SQL injection test payloads"""
        return TestConfig.SQL_INJECTION_PAYLOADS

    def generate_xss_payloads(self) -> List[str]:
        """Generate XSS test payloads"""
        return TestConfig.XSS_PAYLOADS

    def create_test_session(self) -> requests.Session:
        """Create a new test session"""
        session = requests.Session()
        session.headers.update({
            'User-Agent': 'TastyIgniter-Test-Suite/1.0',
            'Content-Type': 'application/json'
        })
        return session

    def cleanup_test_data(self, test_data: List[Dict]) -> None:
        """Clean up test data after tests"""
        # Implementation depends on TastyIgniter's cleanup mechanisms
        pass

    def assert_response_time(self, response_time: float, threshold: float = 3.0) -> bool:
        """Assert that response time is within acceptable threshold"""
        return response_time <= threshold

    def assert_status_code(self, response: requests.Response, expected_code: int) -> bool:
        """Assert that response status code matches expected"""
        return response.status_code == expected_code
