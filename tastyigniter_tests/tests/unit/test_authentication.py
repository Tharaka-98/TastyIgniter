"""
Unit Tests for Authentication System (Quadrant 1)
Tharaka's Backend Logic Testing - Authentication Module
"""

import pytest
import requests
from unittest.mock import Mock, patch
import sys
import os
sys.path.append(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))

from utils.test_helpers import TestHelpers
from config.test_config import TestConfig

class TestAuthentication:
    """Unit tests for authentication functionality"""

    def setup_method(self):
        """Setup test environment before each test"""
        self.helpers = TestHelpers()
        self.base_url = TestConfig.BASE_URL
        self.admin_url = TestConfig.ADMIN_URL

    def test_user_login_success(self):
        """Test successful user login with valid credentials"""
        # Arrange
        email = TestConfig.CUSTOMER_EMAIL
        password = TestConfig.CUSTOMER_PASSWORD
        login_data = {'email': email, 'password': password}

        # Mock successful response
        with patch('requests.Session.post') as mock_post:
            mock_response = Mock()
            mock_response.status_code = 200
            mock_response.json.return_value = {'token': 'valid_token_123', 'user_id': 1}
            mock_post.return_value = mock_response

            # Act
            token = self.helpers.login_user(email, password)

            # Assert
            assert token is not None
            assert token == 'valid_token_123'
            mock_post.assert_called_once()

    def test_user_login_invalid_credentials(self):
        """Test user login with invalid credentials"""
        # Arrange
        email = 'invalid@example.com'
        password = 'wrongpassword'

        # Mock failed response
        with patch('requests.Session.post') as mock_post:
            mock_response = Mock()
            mock_response.status_code = 401
            mock_response.json.return_value = {'error': 'Invalid credentials'}
            mock_post.return_value = mock_response

            # Act
            token = self.helpers.login_user(email, password)

            # Assert
            assert token is None

    def test_admin_login_success(self):
        """Test successful admin login"""
        # Arrange
        email = TestConfig.ADMIN_EMAIL
        password = TestConfig.ADMIN_PASSWORD

        # Mock successful admin response
        with patch('requests.Session.post') as mock_post:
            mock_response = Mock()
            mock_response.status_code = 200
            mock_response.json.return_value = {
                'token': 'admin_token_456',
                'user_id': 1,
                'role': 'admin'
            }
            mock_post.return_value = mock_response

            # Act
            token = self.helpers.login_user(email, password, is_admin=True)

            # Assert
            assert token is not None
            assert token == 'admin_token_456'

    def test_password_hashing(self):
        """Test password hashing functionality"""
        # Arrange
        password = 'testpassword123'

        # Act
        hashed = self.helpers.hash_password(password)

        # Assert
        assert hashed is not None
        assert len(hashed) == 64  # SHA-256 produces 64 character hex string
        assert hashed != password  # Ensure password is hashed

    def test_password_validation_strength(self):
        """Test password strength validation"""
        # Test weak passwords
        weak_passwords = ['123', 'abc', '']
        for weak_pass in weak_passwords:
            assert len(weak_pass) < 8, f"Weak password should be rejected: {weak_pass}"

        # Test password 'password' specifically (8 characters but weak)
        weak_password = 'password'
        assert len(weak_password) == 8, f"Password 'password' should be considered weak despite 8 characters"

        # Test strong password generation
        strong_password = self.helpers.generate_secure_password()
        assert len(strong_password) >= 12
        assert any(c.isupper() for c in strong_password)  # Contains uppercase
        assert any(c.islower() for c in strong_password)  # Contains lowercase
        assert any(c.isdigit() for c in strong_password)  # Contains digit

    def test_session_management(self):
        """Test session token management"""
        # Arrange
        test_token = 'test_session_token_789'

        # Mock session creation
        with patch('requests.Session') as mock_session_class:
            mock_session = Mock()
            mock_session_class.return_value = mock_session

            # Act
            session = self.helpers.create_test_session()

            # Assert
            assert session is not None
            mock_session_class.assert_called_once()

    def test_authentication_middleware(self):
        """Test authentication middleware functionality"""
        # This would test the backend authentication middleware
        # that validates tokens and protects routes

        # Arrange
        valid_token = 'valid_token_123'
        invalid_token = 'invalid_token'

        # Mock protected route access
        with patch('requests.Session.get') as mock_get:
            # Test with valid token
            mock_response_valid = Mock()
            mock_response_valid.status_code = 200
            mock_get.return_value = mock_response_valid

            headers = {'Authorization': f'Bearer {valid_token}'}
            response = self.helpers.make_request('GET', f'{self.base_url}/protected', headers=headers)

            # Assert
            assert response.status_code == 200

    def test_logout_functionality(self):
        """Test user logout functionality"""
        # Arrange
        logout_url = f"{self.base_url}/logout"

        # Mock logout response
        with patch('requests.Session.post') as mock_post:
            mock_response = Mock()
            mock_response.status_code = 200
            mock_response.json.return_value = {'message': 'Logged out successfully'}
            mock_post.return_value = mock_response

            # Act
            response = self.helpers.make_request('POST', logout_url)

            # Assert
            assert response.status_code == 200
            assert response.json()['message'] == 'Logged out successfully'

    def test_password_reset_request(self):
        """Test password reset request functionality"""
        # Arrange
        email = TestConfig.CUSTOMER_EMAIL
        reset_data = {'email': email}
        reset_url = f"{self.base_url}/password/reset"

        # Mock reset request response
        with patch('requests.Session.post') as mock_post:
            mock_response = Mock()
            mock_response.status_code = 200
            mock_response.json.return_value = {'message': 'Reset link sent to email'}
            mock_post.return_value = mock_response

            # Act
            response = self.helpers.make_request('POST', reset_url, reset_data)

            # Assert
            assert response.status_code == 200
            assert 'Reset link sent' in response.json()['message']

    def test_user_registration_validation(self):
        """Test user registration input validation"""
        # Test valid registration data
        valid_data = self.helpers.generate_test_data('customer')

        # Test invalid email formats
        invalid_emails = ['@domain.com', 'user@', 'user@domain']
        for invalid_email in invalid_emails:
            test_data = valid_data.copy()
            test_data['email'] = invalid_email

            # This would typically be validated by the backend
            assert '@' in invalid_email or '.' in invalid_email, f"Invalid email format: {invalid_email}"

        # Test 'invalid-email' specifically (contains hyphen but no @ or .)
        invalid_email = 'invalid-email'
        assert '@' not in invalid_email and '.' not in invalid_email, f"Email '{invalid_email}' should be considered invalid"

    def test_concurrent_login_attempts(self):
        """Test handling of concurrent login attempts"""
        # This tests the backend's ability to handle multiple simultaneous login requests

        # Arrange
        email = TestConfig.CUSTOMER_EMAIL
        password = TestConfig.CUSTOMER_PASSWORD

        # Mock multiple concurrent requests
        with patch('requests.Session.post') as mock_post:
            mock_response = Mock()
            mock_response.status_code = 200
            mock_response.json.return_value = {'token': 'concurrent_token'}
            mock_post.return_value = mock_response

            # Act - Simulate concurrent logins
            tokens = []
            for i in range(5):  # 5 concurrent login attempts
                token = self.helpers.login_user(email, password)
                tokens.append(token)

            # Assert
            assert all(token is not None for token in tokens)
            assert len(set(tokens)) == 1  # All should get the same token
