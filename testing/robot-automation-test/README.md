# TastyIgniter Robot Framework Test Suite

This directory contains comprehensive automated tests for the TastyIgniter restaurant management system using Robot Framework.

## Test Structure

```
robot-automation-test/
├── config/
│   └── settings.py              # Test configuration and settings
├── data/
│   └── test_data.json           # Test data and fixtures
├── libraries/
│   └── common_keywords.py       # Custom Robot Framework keywords
├── locators/
│   └── page_locators.py         # Page element locators
├── resources/
│   └── common_resources.robot   # Common test resources
├── tests/
│   ├── 01_user_registration.robot    # User registration tests
│   ├── 02_user_login.robot           # User login tests
│   ├── 03_order_placement.robot      # Order placement tests
│   ├── 04_manual_testing.robot       # Manual testing scenarios
│   └── 05_api_testing.robot          # API testing
├── screenshots/                 # Test screenshots (auto-created)
├── reports/                     # Test reports (auto-created)
└── README.md                   # This file
```

## Prerequisites

### 1. Python Environment
- Python 3.8 or higher
- pip package manager

### 2. Browser Drivers
- ChromeDriver (for Chrome browser)
- GeckoDriver (for Firefox browser)

### 3. TastyIgniter Application
- TastyIgniter application running locally
- Database configured and migrated
- Sample data seeded (optional)

## Installation

### 1. Install Python Dependencies
```bash
# Navigate to project root
cd /Users/avishka/My/Tharaka/TastyIgniter

# Install Robot Framework and dependencies
pip install -r requirements.txt
```

### 2. Install Browser Drivers
```bash
# Install ChromeDriver
pip install webdriver-manager

# Or download manually from:
# https://chromedriver.chromium.org/
# https://github.com/mozilla/geckodriver/releases
```

### 3. Configure Test Environment
```bash
# Copy and edit configuration
cp robot-automation-test/config/settings.py.example robot-automation-test/config/settings.py

# Edit settings.py with your application URL and database settings
```

## Running Tests

### 1. Run All Tests
```bash
# Run all test suites
robot robot-automation-test/tests/

# Run with specific output directory
robot -d robot-automation-test/reports robot-automation-test/tests/
```

### 2. Run Specific Test Suites
```bash
# Run only registration tests
robot robot-automation-test/tests/01_user_registration.robot

# Run only login tests
robot robot-automation-test/tests/02_user_login.robot

# Run only order placement tests
robot robot-automation-test/tests/03_order_placement.robot
```

### 3. Run Tests with Tags
```bash
# Run only positive tests
robot --include positive robot-automation-test/tests/

# Run only negative tests
robot --include negative robot-automation-test/tests/

# Run only API tests
robot --include api robot-automation-test/tests/

# Run only manual tests
robot --include manual robot-automation-test/tests/
```

### 4. Run Tests with Specific Browser
```bash
# Run with Chrome browser
BROWSER=chrome robot robot-automation-test/tests/

# Run with Firefox browser
BROWSER=firefox robot robot-automation-test/tests/

# Run in headless mode
HEADLESS=true robot robot-automation-test/tests/
```

## Test Categories

### 1. User Registration Tests (`01_user_registration.robot`)
- **Valid User Registration**: Test successful registration with valid data
- **Invalid Email**: Test registration with invalid email format
- **Mismatched Passwords**: Test registration with password mismatch
- **Empty Fields**: Test registration with empty required fields
- **Existing Email**: Test registration with already existing email

**Tags**: `registration`, `positive`, `negative`

### 2. User Login Tests (`02_user_login.robot`)
- **Valid User Login**: Test successful login with valid credentials
- **Invalid Credentials**: Test login with invalid email/password
- **Empty Fields**: Test login with empty fields
- **Remember Me**: Test login with remember me functionality
- **Admin Login**: Test admin panel access

**Tags**: `login`, `positive`, `negative`, `admin`

### 3. Order Placement Tests (`03_order_placement.robot`)
- **Complete Order Flow**: End-to-end order placement
- **Add Items to Cart**: Test adding menu items to cart
- **Update Cart**: Test updating item quantities
- **Remove Items**: Test removing items from cart
- **Payment Processing**: Test different payment methods
- **Order Validation**: Test order with invalid data

**Tags**: `order`, `positive`, `negative`, `e2e`

### 4. Manual Testing (`04_manual_testing.robot`)
- **Manual Registration**: Interactive registration testing
- **Manual Login**: Interactive login testing
- **Manual Order Placement**: Interactive order process
- **Manual Menu Browsing**: Interactive menu exploration
- **Manual Cart Management**: Interactive cart operations
- **Manual Payment**: Interactive payment testing
- **Manual Admin Panel**: Interactive admin functionality

**Tags**: `manual`

### 5. API Testing (`05_api_testing.robot`)
- **User Registration API**: Test registration endpoint
- **User Login API**: Test login endpoint
- **Menu Items API**: Test menu retrieval
- **Order Creation API**: Test order creation
- **Order Management API**: Test order operations
- **Authentication**: Test API authentication
- **Rate Limiting**: Test API rate limits

**Tags**: `api`, `positive`, `negative`, `performance`

## Configuration

### Environment Variables
```bash
# Application settings
export APP_URL="http://localhost:8000"
export ADMIN_URL="http://localhost:8000/admin"
export API_URL="http://localhost:8000/api"

# Browser settings
export BROWSER="chrome"
export HEADLESS="false"
export WINDOW_WIDTH="1920"
export WINDOW_HEIGHT="1080"

# Database settings (for API tests)
export DB_HOST="localhost"
export DB_PORT="3306"
export DB_DATABASE="tastyigniter"
export DB_USERNAME="root"
export DB_PASSWORD=""
```

### Test Data
Edit `robot-automation-test/data/test_data.json` to customize test data:
- User credentials
- Menu items
- Order details
- Payment information

## Reports and Screenshots

### Test Reports
- HTML reports are generated in `robot-automation-test/reports/`
- Include detailed test results, logs, and screenshots
- Open `robot-automation-test/reports/report.html` in browser

### Screenshots
- Screenshots are automatically captured on test failures
- Stored in `robot-automation-test/screenshots/`
- Include timestamp and test name

## Continuous Integration

### GitHub Actions Example
```yaml
name: Robot Framework Tests
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v2
    - name: Set up Python
      uses: actions/setup-python@v2
      with:
        python-version: 3.8
    - name: Install dependencies
      run: |
        pip install -r requirements.txt
    - name: Run tests
      run: |
        robot -d reports robot-automation-test/tests/
```

## Troubleshooting

### Common Issues

1. **Browser Driver Issues**
   ```bash
   # Update ChromeDriver
   pip install --upgrade webdriver-manager
   ```

2. **Element Not Found**
   - Check if application is running
   - Verify element locators in `page_locators.py`
   - Increase timeout values in `settings.py`

3. **Database Connection Issues**
   - Verify database settings in `settings.py`
   - Ensure database is running and accessible
   - Check database credentials

4. **Test Data Issues**
   - Verify test data in `test_data.json`
   - Ensure test users exist in database
   - Check application configuration

### Debug Mode
```bash
# Run with debug logging
robot --loglevel DEBUG robot-automation-test/tests/

# Run single test with debug
robot --loglevel DEBUG robot-automation-test/tests/01_user_registration.robot
```

## Best Practices

1. **Test Isolation**: Each test should be independent
2. **Data Cleanup**: Clean up test data after tests
3. **Screenshots**: Take screenshots on failures
4. **Logging**: Use descriptive log messages
5. **Tags**: Use meaningful tags for test categorization
6. **Timeouts**: Set appropriate timeouts for different operations
7. **Error Handling**: Handle expected and unexpected errors gracefully

## Contributing

1. Follow Robot Framework best practices
2. Use descriptive test names and documentation
3. Add appropriate tags to tests
4. Update test data as needed
5. Keep locators up-to-date with UI changes
6. Add new test cases for new features

## Support

For issues and questions:
1. Check the troubleshooting section
2. Review test logs and screenshots
3. Verify application configuration
4. Check Robot Framework documentation
5. Create GitHub issues for bugs or feature requests
