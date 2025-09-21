# TastyIgniter Unit Tests

Unit tests for TastyIgniter restaurant management system.

## Setup

1. Install Python dependencies:
```bash
pip install -r requirements.txt
```

2. Make sure TastyIgniter is running on localhost:8000

## Running Tests

Run all unit tests:
```bash
python -m pytest tests/ -v
```

Run specific test files:
```bash
python -m pytest tests/unit/test_authentication.py -v
python -m pytest tests/unit/test_menu_system.py -v
python -m pytest tests/backend/test_order_logic.py -v
```

## Test Files

- `tests/unit/test_authentication.py` - Authentication system tests
- `tests/unit/test_menu_system.py` - Menu management tests
- `tests/backend/test_order_logic.py` - Order processing tests

## Notes

- Tests use mocking, so they don't require a real database
- Make sure TastyIgniter server is running before running tests
- Some tests may fail if the server endpoints don't match exactly