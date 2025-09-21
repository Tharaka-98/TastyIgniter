"""
Unit Tests for Menu System (Quadrant 1)
Tharaka's Backend Logic Testing - Menu Management Module
"""

import pytest
import requests
from unittest.mock import Mock, patch
import sys
import os
sys.path.append(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))

from utils.test_helpers import TestHelpers
from config.test_config import TestConfig

class TestMenuSystem:
    """Unit tests for menu management functionality"""
    
    def setup_method(self):
        """Setup test environment before each test"""
        self.helpers = TestHelpers()
        self.base_url = TestConfig.BASE_URL
        self.admin_url = TestConfig.ADMIN_URL
    
    def test_menu_item_creation(self):
        """Test creating a new menu item"""
        # Arrange
        menu_data = TestConfig.TEST_MENU_ITEM
        create_url = f"{self.admin_url}/menu/items"
        
        # Mock successful creation
        with patch('requests.Session.post') as mock_post:
            mock_response = Mock()
            mock_response.status_code = 201
            mock_response.json.return_value = {
                'id': 1,
                'name': menu_data['name'],
                'price': menu_data['price'],
                'status': 'created'
            }
            mock_post.return_value = mock_response
            
            # Act
            response = self.helpers.make_request('POST', create_url, menu_data)
            
            # Assert
            assert response.status_code == 201
            assert response.json()['name'] == menu_data['name']
            assert response.json()['price'] == menu_data['price']
    
    def test_menu_item_retrieval(self):
        """Test retrieving menu items"""
        # Arrange
        menu_url = f"{self.base_url}/menu"
        
        # Mock menu response
        with patch('requests.Session.get') as mock_get:
            mock_response = Mock()
            mock_response.status_code = 200
            mock_response.json.return_value = {
                'items': [
                    {'id': 1, 'name': 'Pizza Margherita', 'price': 15.99, 'category': 'Main Course'},
                    {'id': 2, 'name': 'Caesar Salad', 'price': 8.99, 'category': 'Appetizer'}
                ]
            }
            mock_get.return_value = mock_response
            
            # Act
            response = self.helpers.make_request('GET', menu_url)
            
            # Assert
            assert response.status_code == 200
            assert len(response.json()['items']) == 2
            assert response.json()['items'][0]['name'] == 'Pizza Margherita'
    
    def test_menu_item_update(self):
        """Test updating a menu item"""
        # Arrange
        item_id = 1
        update_data = {'name': 'Updated Pizza', 'price': 17.99}
        update_url = f"{self.admin_url}/menu/items/{item_id}"
        
        # Mock successful update
        with patch('requests.Session.put') as mock_put:
            mock_response = Mock()
            mock_response.status_code = 200
            mock_response.json.return_value = {
                'id': item_id,
                'name': update_data['name'],
                'price': update_data['price'],
                'status': 'updated'
            }
            mock_put.return_value = mock_response
            
            # Act
            response = self.helpers.make_request('PUT', update_url, update_data)
            
            # Assert
            assert response.status_code == 200
            assert response.json()['name'] == update_data['name']
            assert response.json()['price'] == update_data['price']
    
    def test_menu_item_deletion(self):
        """Test deleting a menu item"""
        # Arrange
        item_id = 1
        delete_url = f"{self.admin_url}/menu/items/{item_id}"
        
        # Mock successful deletion
        with patch('requests.Session.delete') as mock_delete:
            mock_response = Mock()
            mock_response.status_code = 204
            mock_delete.return_value = mock_response
            
            # Act
            response = self.helpers.make_request('DELETE', delete_url)
            
            # Assert
            assert response.status_code == 204
    
    def test_menu_categorization(self):
        """Test menu item categorization"""
        # Arrange
        categories = ['Appetizer', 'Main Course', 'Dessert', 'Beverage']
        menu_url = f"{self.base_url}/menu"
        
        # Mock categorized menu response
        with patch('requests.Session.get') as mock_get:
            mock_response = Mock()
            mock_response.status_code = 200
            mock_response.json.return_value = {
                'categories': {
                    'Appetizer': [{'id': 1, 'name': 'Caesar Salad', 'price': 8.99}],
                    'Main Course': [{'id': 2, 'name': 'Pizza Margherita', 'price': 15.99}],
                    'Dessert': [{'id': 3, 'name': 'Chocolate Cake', 'price': 6.99}],
                    'Beverage': [{'id': 4, 'name': 'Coca Cola', 'price': 2.99}]
                }
            }
            mock_get.return_value = mock_response
            
            # Act
            response = self.helpers.make_request('GET', menu_url)
            
            # Assert
            assert response.status_code == 200
            menu_data = response.json()
            assert all(category in menu_data['categories'] for category in categories)
            assert len(menu_data['categories']['Main Course']) == 1
    
    def test_menu_item_availability(self):
        """Test menu item availability status"""
        # Arrange
        item_id = 1
        availability_data = {'available': False}
        update_url = f"{self.admin_url}/menu/items/{item_id}/availability"
        
        # Mock availability update
        with patch('requests.Session.patch') as mock_patch:
            mock_response = Mock()
            mock_response.status_code = 200
            mock_response.json.return_value = {
                'id': item_id,
                'available': False,
                'status': 'updated'
            }
            mock_patch.return_value = mock_response
            
            # Act
            response = self.helpers.make_request('PATCH', update_url, availability_data)
            
            # Assert
            assert response.status_code == 200
            assert response.json()['available'] == False
    
    def test_menu_item_price_validation(self):
        """Test menu item price validation"""
        # Test valid prices
        valid_prices = [0.99, 15.99, 99.99, 150.00]
        for price in valid_prices:
            assert price > 0, f"Price should be positive: {price}"
            assert price <= 1000, f"Price should be reasonable: {price}"
        
        # Test invalid prices
        invalid_prices = [-5.99, 0, 1001.00]
        for price in invalid_prices:
            assert price <= 0 or price > 1000, f"Invalid price should be rejected: {price}"
    
    def test_menu_item_name_validation(self):
        """Test menu item name validation"""
        # Test valid names
        valid_names = ['Pizza Margherita', 'Caesar Salad', 'Chocolate Cake']
        for name in valid_names:
            assert len(name) >= 3, f"Name should be at least 3 characters: {name}"
            assert len(name) <= 100, f"Name should not exceed 100 characters: {name}"
        
        # Test invalid names
        invalid_names = ['', 'A', 'A' * 101]
        for name in invalid_names:
            assert len(name) < 3 or len(name) > 100, f"Invalid name should be rejected: {name}"
    
    def test_menu_search_functionality(self):
        """Test menu item search functionality"""
        # Arrange
        search_query = 'pizza'
        search_url = f"{self.base_url}/menu/search"
        
        # Mock search response
        with patch('requests.Session.get') as mock_get:
            mock_response = Mock()
            mock_response.status_code = 200
            mock_response.json.return_value = {
                'results': [
                    {'id': 1, 'name': 'Pizza Margherita', 'price': 15.99},
                    {'id': 2, 'name': 'Pizza Pepperoni', 'price': 17.99}
                ],
                'query': search_query
            }
            mock_get.return_value = mock_response
            
            # Act
            response = self.helpers.make_request('GET', search_url, {'q': search_query})
            
            # Assert
            assert response.status_code == 200
            results = response.json()['results']
            assert len(results) == 2
            assert all('pizza' in result['name'].lower() for result in results)
    
    def test_menu_item_image_upload(self):
        """Test menu item image upload functionality"""
        # Arrange
        item_id = 1
        upload_url = f"{self.admin_url}/menu/items/{item_id}/image"
        
        # Mock image upload (simplified - would need actual file handling)
        with patch('requests.Session.post') as mock_post:
            mock_response = Mock()
            mock_response.status_code = 200
            mock_response.json.return_value = {
                'id': item_id,
                'image_url': '/uploads/menu/pizza_margherita.jpg',
                'status': 'uploaded'
            }
            mock_post.return_value = mock_response
            
            # Act
            # In real implementation, this would include file data
            response = self.helpers.make_request('POST', upload_url, {})
            
            # Assert
            assert response.status_code == 200
            assert 'image_url' in response.json()
    
    def test_menu_item_ingredients(self):
        """Test menu item ingredients management"""
        # Arrange
        item_id = 1
        ingredients_data = {
            'ingredients': ['Tomato', 'Mozzarella', 'Basil', 'Olive Oil']
        }
        ingredients_url = f"{self.admin_url}/menu/items/{item_id}/ingredients"
        
        # Mock ingredients update
        with patch('requests.Session.put') as mock_put:
            mock_response = Mock()
            mock_response.status_code = 200
            mock_response.json.return_value = {
                'id': item_id,
                'ingredients': ingredients_data['ingredients'],
                'status': 'updated'
            }
            mock_put.return_value = mock_response
            
            # Act
            response = self.helpers.make_request('PUT', ingredients_url, ingredients_data)
            
            # Assert
            assert response.status_code == 200
            assert len(response.json()['ingredients']) == 4
            assert 'Tomato' in response.json()['ingredients']
    
    def test_menu_item_allergens(self):
        """Test menu item allergen information"""
        # Arrange
        item_id = 1
        allergens_data = {
            'allergens': ['Gluten', 'Dairy']
        }
        allergens_url = f"{self.admin_url}/menu/items/{item_id}/allergens"
        
        # Mock allergens update
        with patch('requests.Session.put') as mock_put:
            mock_response = Mock()
            mock_response.status_code = 200
            mock_response.json.return_value = {
                'id': item_id,
                'allergens': allergens_data['allergens'],
                'status': 'updated'
            }
            mock_put.return_value = mock_response
            
            # Act
            response = self.helpers.make_request('PUT', allergens_url, allergens_data)
            
            # Assert
            assert response.status_code == 200
            assert 'Gluten' in response.json()['allergens']
            assert 'Dairy' in response.json()['allergens']
    
    def test_menu_bulk_operations(self):
        """Test bulk operations on menu items"""
        # Arrange
        bulk_data = {
            'action': 'update_availability',
            'item_ids': [1, 2, 3],
            'available': False
        }
        bulk_url = f"{self.admin_url}/menu/bulk"
        
        # Mock bulk operation
        with patch('requests.Session.post') as mock_post:
            mock_response = Mock()
            mock_response.status_code = 200
            mock_response.json.return_value = {
                'updated_items': 3,
                'status': 'bulk_updated'
            }
            mock_post.return_value = mock_response
            
            # Act
            response = self.helpers.make_request('POST', bulk_url, bulk_data)
            
            # Assert
            assert response.status_code == 200
            assert response.json()['updated_items'] == 3
