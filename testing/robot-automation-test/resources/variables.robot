*** Settings ***
Documentation    Common variables for TastyIgniter Robot Framework tests

*** Variables ***
# Application URLs
${APP_URL}          http://localhost:8000
${ADMIN_URL}        ${APP_URL}/admin
${API_URL}          ${APP_URL}/api
${LOGIN_URL}        ${APP_URL}/login
${REGISTER_URL}     ${APP_URL}/register
${MENU_URL}         ${APP_URL}/menu
${CART_URL}         ${APP_URL}/cart
${CHECKOUT_URL}     ${APP_URL}/checkout

# Browser settings
${BROWSER}          chrome
${HEADLESS}        false
${WINDOW_WIDTH}    1920
${WINDOW_HEIGHT}   1080

# Timeouts (in seconds)
${DEFAULT_TIMEOUT}    10
${LONG_TIMEOUT}       30
${SHORT_TIMEOUT}      5

# Test user credentials
${TEST_USER_EMAIL}     test@example.com
${TEST_USER_PASSWORD}  password123
${TEST_USER_NAME}      Test User

# Admin credentials
${ADMIN_EMAIL}         admin@example.com
${ADMIN_PASSWORD}      admin123

# Database settings
${DB_HOST}             localhost
${DB_PORT}             3306
${DB_NAME}             tastyigniter
${DB_USER}             root
${DB_PASSWORD}

# Test data paths
${TEST_DATA_DIR}       ../data
${SCREENSHOTS_DIR}     ../screenshots
${REPORTS_DIR}         ../reports
