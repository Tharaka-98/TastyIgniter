# Driver Assignment & Order Status Automation Testing Guide

This guide explains how to run functional tests for manual driver assignment and automated order status updates using Robot Framework.

## Overview

The test suite includes two main functional test categories:

1. **Driver Assignment Tests** (`07_driver_assignment.robot`)
   - Manual driver assignment to orders
   - Bulk driver assignment
   - Driver reassignment
   - Assignment history tracking
   - Error handling for unavailable drivers

2. **Order Status Automation Tests** (`08_order_status_automation.robot`)
   - Automated status transitions (pending → confirmed → preparing → ready → out_for_delivery → delivered)
   - Bulk order automation
   - Conditional automation rules
   - Notification automation
   - Error handling and validation

## Prerequisites

### 1. Environment Setup
```bash
# Navigate to project root
cd /Users/avishka/My/Tharaka/TastyIgniter

# Install dependencies
pip install -r testing/robot-automation-test/requirements.txt

# Set environment variables
export APP_URL="http://localhost:8000"
export ADMIN_URL="http://localhost:8000/admin"
export API_URL="http://localhost:8000/api"
export BROWSER="chrome"
export HEADLESS="false"
```

### 2. Application Requirements
- TastyIgniter application running on localhost:8000
- Admin panel accessible
- Database configured with test data
- API endpoints available

### 3. Test Data Setup
Ensure the following test data exists in your database:
- Admin user: `admin@tastyigniter.com` / `admin123`
- Test drivers with different availability statuses
- Sample orders in various statuses
- Customer accounts for order creation

## Running the Tests

### Method 1: Using Python Test Runner

#### Run Driver Assignment Tests
```bash
# Run all driver assignment tests
python testing/robot-automation-test/run-tests.py driver

# Run with specific browser
python testing/robot-automation-test/run-tests.py driver --browser firefox

# Run in headless mode
python testing/robot-automation-test/run-tests.py driver --headless

# Run with debug logging
python testing/robot-automation-test/run-tests.py driver --loglevel DEBUG
```

#### Run Order Status Automation Tests
```bash
# Run all automation tests
python testing/robot-automation-test/run-tests.py automation

# Run with specific tags
python testing/robot-automation-test/run-tests.py automation --include positive

# Run with custom output directory
python testing/robot-automation-test/run-tests.py automation --output custom_reports
```

#### Run Both Test Suites
```bash
# Run driver assignment and automation tests
python testing/robot-automation-test/run-tests.py driver
python testing/robot-automation-test/run-tests.py automation

# Or run all tests (includes these new tests)
python testing/robot-automation-test/run-tests.py all
```

### Method 2: Using Shell Script

#### Run Driver Assignment Tests
```bash
# Make script executable
chmod +x testing/robot-automation-test/run-robot-tests.sh

# Run driver assignment tests
./testing/robot-automation-test/run-robot-tests.sh driver

# Run with Firefox browser
./testing/robot-automation-test/run-robot-tests.sh driver --browser firefox

# Run in headless mode
./testing/robot-automation-test/run-robot-tests.sh driver --headless

# Run with specific tags
./testing/robot-automation-test/run-robot-tests.sh driver --tags positive
```

#### Run Order Status Automation Tests
```bash
# Run automation tests
./testing/robot-automation-test/run-robot-tests.sh automation

# Run with debug logging
./testing/robot-automation-test/run-robot-tests.sh automation --loglevel DEBUG

# Run with custom output directory
./testing/robot-automation-test/run-robot-tests.sh automation --output automation_reports
```

### Method 3: Direct Robot Framework Commands

#### Run Driver Assignment Tests
```bash
# Navigate to project root
cd /Users/avishka/My/Tharaka/TastyIgniter

# Run driver assignment tests
robot -d testing/robot-automation-test/reports testing/robot-automation-test/tests/07_driver_assignment.robot

# Run with specific tags
robot -d testing/robot-automation-test/reports --include positive testing/robot-automation-test/tests/07_driver_assignment.robot

# Run with debug logging
robot -d testing/robot-automation-test/reports --loglevel DEBUG testing/robot-automation-test/tests/07_driver_assignment.robot
```

#### Run Order Status Automation Tests
```bash
# Run automation tests
robot -d testing/robot-automation-test/reports testing/robot-automation-test/tests/08_order_status_automation.robot

# Run with specific tags
robot -d testing/robot-automation-test/reports --include automation testing/robot-automation-test/tests/08_order_status_automation.robot

# Run with custom output directory
robot -d automation_reports testing/robot-automation-test/tests/08_order_status_automation.robot
```

## Test Execution Examples

### Example 1: Run Driver Assignment Tests with Chrome
```bash
cd /Users/avishka/My/Tharaka/TastyIgniter
export BROWSER=chrome
export HEADLESS=false
python testing/robot-automation-test/run-tests.py driver
```

**Expected Output:**
```
🔍 Checking prerequisites...
✅ Robot Framework 6.1.1 found
✅ TastyIgniter application is running
🚗 Running driver assignment tests...
📝 Command: robot --outputdir /Users/avishka/My/Tharaka/TastyIgniter/testing/robot-automation-test/reports --loglevel INFO testing/robot-automation-test/tests/07_driver_assignment.robot
✅ Tests completed successfully
📊 Test report available at: /Users/avishka/My/Tharaka/TastyIgniter/testing/robot-automation-test/reports/report.html
🎉 All tests passed!
```

### Example 2: Run Order Status Automation Tests in Headless Mode
```bash
cd /Users/avishka/My/Tharaka/TastyIgniter
export BROWSER=chrome
export HEADLESS=true
python testing/robot-automation-test/run-tests.py automation --headless
```

**Expected Output:**
```
🔍 Checking prerequisites...
✅ Robot Framework 6.1.1 found
✅ TastyIgniter application is running
🤖 Running order status automation tests...
📝 Command: robot --outputdir /Users/avishka/My/Tharaka/TastyIgniter/testing/robot-automation-test/reports --loglevel INFO testing/robot-automation-test/tests/08_order_status_automation.robot
✅ Tests completed successfully
📊 Test report available at: /Users/avishka/My/Tharaka/TastyIgniter/testing/robot-automation-test/reports/report.html
🎉 All tests passed!
```

### Example 3: Run Both Test Suites with Custom Output
```bash
cd /Users/avishka/My/Tharaka/TastyIgniter
python testing/robot-automation-test/run-tests.py driver --output driver_reports
python testing/robot-automation-test/run-tests.py automation --output automation_reports
```

## Viewing Test Results

### 1. HTML Reports
After test execution, open the HTML report in your browser:

```bash
# Open the main report
open testing/robot-automation-test/reports/report.html

# Or specify the full path
open /Users/avishka/My/Tharaka/TastyIgniter/testing/robot-automation-test/reports/report.html
```

### 2. Log Files
Check the detailed logs for debugging:

```bash
# View log file
cat testing/robot-automation-test/reports/log.html

# View output file
cat testing/robot-automation-test/reports/output.xml
```

### 3. Screenshots
Screenshots are automatically captured on test failures:

```bash
# View screenshots directory
ls -la testing/robot-automation-test/screenshots/

# Open screenshots in Finder (macOS)
open testing/robot-automation-test/screenshots/
```

## Test Categories and Tags

### Driver Assignment Tests
- **Tags**: `driver`, `assignment`, `admin`, `positive`, `negative`
- **Test Cases**:
  - Manual Driver Assignment
  - Assign Driver To Multiple Orders
  - Driver Assignment With Unavailable Driver
  - Driver Assignment With No Available Drivers
  - Reassign Driver To Different Order
  - View Driver Assignment History

### Order Status Automation Tests
- **Tags**: `automation`, `status`, `positive`, `negative`, `bulk`, `conditions`, `notifications`
- **Test Cases**:
  - Automated Order Status Update (various transitions)
  - Bulk Order Status Automation
  - Order Status Automation With Conditions
  - Order Status Automation With Notifications
  - Disable Order Status Automation
  - Order Status Automation Error Handling

## Running Specific Test Cases

### Run Only Positive Tests
```bash
python testing/robot-automation-test/run-tests.py driver --include positive
python testing/robot-automation-test/run-tests.py automation --include positive
```

### Run Only Negative Tests
```bash
python testing/robot-automation-test/run-tests.py driver --include negative
python testing/robot-automation-test/run-tests.py automation --include negative
```

### Run Tests with Multiple Tags
```bash
python testing/robot-automation-test/run-tests.py driver --include "driver AND admin"
python testing/robot-automation-test/run-tests.py automation --include "automation AND status"
```

## Troubleshooting

### Common Issues

1. **Application Not Running**
   ```bash
   # Check if application is running
   curl http://localhost:8000
   
   # Start the application if needed
   php artisan serve
   ```

2. **Browser Driver Issues**
   ```bash
   # Update ChromeDriver
   pip install --upgrade webdriver-manager
   
   # Or install manually
   brew install chromedriver  # macOS
   ```

3. **Database Connection Issues**
   ```bash
   # Check database connection
   php artisan migrate:status
   
   # Run migrations if needed
   php artisan migrate
   ```

4. **Test Data Issues**
   ```bash
   # Seed test data
   php artisan db:seed --class=TestDataSeeder
   ```

### Debug Mode
```bash
# Run with maximum debugging
python testing/robot-automation-test/run-tests.py driver --loglevel TRACE
python testing/robot-automation-test/run-tests.py automation --loglevel TRACE
```

### Verbose Output
```bash
# Run with verbose output
robot -d testing/robot-automation-test/reports --loglevel DEBUG testing/robot-automation-test/tests/07_driver_assignment.robot
```

## Continuous Integration

### GitHub Actions Example
```yaml
name: Driver Assignment & Automation Tests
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
        pip install -r testing/robot-automation-test/requirements.txt
    - name: Run driver assignment tests
      run: |
        python testing/robot-automation-test/run-tests.py driver --headless
    - name: Run automation tests
      run: |
        python testing/robot-automation-test/run-tests.py automation --headless
```

## Best Practices

1. **Test Isolation**: Each test should be independent
2. **Data Cleanup**: Clean up test data after tests
3. **Screenshots**: Take screenshots on failures
4. **Logging**: Use descriptive log messages
5. **Tags**: Use meaningful tags for test categorization
6. **Timeouts**: Set appropriate timeouts for different operations
7. **Error Handling**: Handle expected and unexpected errors gracefully

## Support

For issues and questions:
1. Check the troubleshooting section
2. Review test logs and screenshots
3. Verify application configuration
4. Check Robot Framework documentation
5. Create GitHub issues for bugs or feature requests
