*** Settings ***
Documentation    User Login Tests for TastyIgniter
Library          SeleniumLibrary
Library          Collections
Library          RequestsLibrary
Resource         ../resources/variables.robot
Resource         ../resources/locators.robot
Variables        ../data/test_data.json

*** Test Cases ***
Valid User Login
    [Documentation]    Test successful login with valid credentials
    [Tags]    login    positive
    [Setup]    Open Browser And Navigate To Login Page
    [Teardown]    Close Browser

    # Fill login form with valid credentials
    Fill Login Form    ${users.valid_user.email}    ${users.valid_user.password}

    # Submit login form
    Click Login Button

    # Verify successful login
    Wait Until Page Contains Element    //body
    Verify User Is Logged In
    Verify User Is Redirected To Home Page

Login With Invalid Email
    [Documentation]    Test login with invalid email
    [Tags]    login    negative
    [Setup]    Open Browser And Navigate To Login Page
    [Teardown]    Close Browser

    # Fill login form with invalid email
    Fill Login Form    invalid@example.com    ${users.valid_user.password}

    # Submit login form
    Click Login Button

    # Verify error message
    Wait For Error Message    Invalid credentials

Login With Invalid Password
    [Documentation]    Test login with invalid password
    [Tags]    login    negative
    [Setup]    Open Browser And Navigate To Login Page
    [Teardown]    Close Browser

    # Fill login form with invalid password
    Fill Login Form    ${users.valid_user.email}    wrongpassword

    # Submit login form
    Click Login Button

    # Verify error message
    Wait For Error Message    Invalid credentials

Login With Empty Fields
    [Documentation]    Test login with empty fields
    [Tags]    login    negative
    [Setup]    Open Browser And Navigate To Login Page
    [Teardown]    Close Browser

    # Submit empty login form
    Click Login Button

    # Verify validation errors
    Wait For Error Message    Email is required
    Wait For Error Message    Password is required

Login With Remember Me
    [Documentation]    Test login with remember me checkbox
    [Tags]    login    positive
    [Setup]    Open Browser And Navigate To Login Page
    [Teardown]    Close Browser

    # Fill login form with valid credentials
    Fill Login Form    ${users.valid_user.email}    ${users.valid_user.password}

    # Check remember me checkbox
    Check Remember Me Checkbox

    # Submit login form
    Click Login Button

    # Verify successful login
    Wait Until Page Contains Element    //body
    Verify User Is Logged In

Admin Login
    [Documentation]    Test admin login functionality
    [Tags]    login    admin
    [Setup]    Open Browser And Navigate To Admin Login Page
    [Teardown]    Close Browser

    # Fill admin login form
    Fill Login Form    ${users.admin_user.email}    ${users.admin_user.password}

    # Submit login form
    Click Login Button

    # Verify admin dashboard access
    Wait Until Page Contains Element    //body
    Verify Admin Dashboard Is Displayed

*** Keywords ***
Open Browser And Navigate To Login Page
    Open Browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element    //body

Open Browser And Navigate To Admin Login Page
    Open Browser    ${ADMIN_URL}/login    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element    //body

Fill Login Form
    [Arguments]    ${email}    ${password}
    Wait Until Element Is Visible    ${LOGIN_EMAIL_INPUT}
    Input Text    ${LOGIN_EMAIL_INPUT}    ${email}
    Wait Until Element Is Visible    ${LOGIN_PASSWORD_INPUT}
    Input Text    ${LOGIN_PASSWORD_INPUT}    ${password}

Click Login Button
    Wait Until Element Is Visible    ${LOGIN_BUTTON}
    Click Element    ${LOGIN_BUTTON}

Check Remember Me Checkbox
    Wait Until Element Is Visible    ${LOGIN_REMEMBER_ME_CHECKBOX}
    Click Element    ${LOGIN_REMEMBER_ME_CHECKBOX}

Wait For Error Message
    [Arguments]    ${message}
    Wait Until Page Contains    ${message}
    Page Should Contain    ${message}

Verify User Is Logged In
    Wait Until Element Is Visible    ${HOME_USER_MENU}
    Wait Until Element Is Visible    ${HOME_LOGOUT_LINK}

Verify User Is Redirected To Home Page
    Wait Until Page Contains Element    //body
    ${current_url}    Get Location
    Should Contain    ${current_url}    ${APP_URL}

Verify Admin Dashboard Is Displayed
    Wait Until Element Is Visible    ${ADMIN_DASHBOARD}
    Wait Until Element Is Visible    ${ADMIN_ORDERS_MENU}
