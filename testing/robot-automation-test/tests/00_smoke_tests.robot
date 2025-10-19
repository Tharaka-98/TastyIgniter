*** Settings ***
Documentation    Smoke Tests for TastyIgniter - Basic functionality verification
Library          SeleniumLibrary
Library          Collections
Library          ../libraries/common_keywords.py
Resource         ../resources/common_resources.robot
Variables        ../data/test_data.json

*** Variables ***
${SMOKE_TEST_TIMEOUT}    30s

*** Test Cases ***
Application Homepage Loads
    [Documentation]    Verify that the application homepage loads successfully
    [Tags]    smoke    critical
    [Setup]    Open Browser And Navigate To Home Page
    [Teardown]    Close Browser

    # Verify page loads
    Wait For Page Load
    Verify Page Title Contains    TastyIgniter

    # Verify basic elements are present
    Verify Element Is Visible    ${HomePageLocators.LOGO}
    Verify Element Is Visible    ${HomePageLocators.NAVIGATION_MENU}

User Can Access Login Page
    [Documentation]    Verify that users can access the login page
    [Tags]    smoke    critical
    [Setup]    Open Browser And Navigate To Login Page
    [Teardown]    Close Browser

    # Verify login page loads
    Wait For Page Load
    Verify Current URL Contains    login

    # Verify login form elements
    Verify Element Is Visible    ${LoginPageLocators.EMAIL_INPUT}
    Verify Element Is Visible    ${LoginPageLocators.PASSWORD_INPUT}
    Verify Element Is Visible    ${LoginPageLocators.LOGIN_BUTTON}

User Can Access Registration Page
    [Documentation]    Verify that users can access the registration page
    [Tags]    smoke    critical
    [Setup]    Open Browser And Navigate To Register Page
    [Teardown]    Close Browser

    # Verify registration page loads
    Wait For Page Load
    Verify Current URL Contains    register

    # Verify registration form elements
    Verify Element Is Visible    ${RegisterPageLocators.NAME_INPUT}
    Verify Element Is Visible    ${RegisterPageLocators.EMAIL_INPUT}
    Verify Element Is Visible    ${RegisterPageLocators.PASSWORD_INPUT}
    Verify Element Is Visible    ${RegisterPageLocators.REGISTER_BUTTON}

Menu Page Is Accessible
    [Documentation]    Verify that the menu page is accessible
    [Tags]    smoke    critical
    [Setup]    Open Browser And Navigate To Menu Page
    [Teardown]    Close Browser

    # Verify menu page loads
    Wait For Page Load
    Verify Current URL Contains    menu

    # Verify menu elements are present
    Verify Element Is Visible    ${MenuPageLocators.MENU_ITEMS}

API Endpoints Are Responsive
    [Documentation]    Verify that basic API endpoints are responsive
    [Tags]    smoke    api    critical
    [Setup]    Create Session    tastyigniter    ${API_URL}
    [Teardown]    Delete All Sessions

    # Test menu API endpoint
    ${response}    GET On Session    tastyigniter    /menu
    Should Be Equal As Numbers    ${response.status_code}    200

    # Test health check endpoint (if available)
    ${response}    GET On Session    tastyigniter    /health
    Should Be True    ${response.status_code} in [200, 404]    # 404 is acceptable if endpoint doesn't exist

Database Connection Is Working
    [Documentation]    Verify that database connection is working
    [Tags]    smoke    database    critical
    [Setup]    Open Browser And Navigate To Home Page
    [Teardown]    Close Browser

    # This is a basic check - in a real scenario, you might test a database-dependent feature
    Wait For Page Load

    # Verify that the page loads without database errors
    ${page_source}    Get Source
    Should Not Contain    ${page_source}    Database connection failed
    Should Not Contain    ${page_source}    SQLSTATE

Basic Navigation Works
    [Documentation]    Verify that basic navigation between pages works
    [Tags]    smoke    navigation
    [Setup]    Open Browser And Navigate To Home Page
    [Teardown]    Close Browser

    # Navigate to menu
    Navigate To Menu Page
    Verify Current URL Contains    menu

    # Navigate to login
    Navigate To URL    ${LOGIN_URL}
    Verify Current URL Contains    login

    # Navigate back to home
    Navigate To Home Page
    Verify Current URL Contains    ${APP_URL}

*** Keywords ***
Open Browser And Navigate To Home Page
    Open Browser    ${APP_URL}    ${BROWSER}
    Maximize Browser Window
    Wait For Page Load

Open Browser And Navigate To Login Page
    Open Browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window
    Wait For Page Load

Open Browser And Navigate To Register Page
    Open Browser    ${REGISTER_URL}    ${BROWSER}
    Maximize Browser Window
    Wait For Page Load

Open Browser And Navigate To Menu Page
    Open Browser    ${MENU_URL}    ${BROWSER}
    Maximize Browser Window
    Wait For Page Load
