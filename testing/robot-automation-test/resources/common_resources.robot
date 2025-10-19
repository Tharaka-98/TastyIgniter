*** Settings ***
Documentation    Common resources for TastyIgniter Robot Framework tests
Library          SeleniumLibrary
Library          Collections
Library          RequestsLibrary
Library          ../libraries/common_keywords.py
Resource         variables.robot
Variables        ../data/test_data.json

*** Keywords ***
Open Browser And Navigate To Register Page
    [Documentation]    Open browser and navigate to registration page
    Open Browser    ${REGISTER_URL}    ${BROWSER}
    Maximize Browser Window
    Wait For Page Load

Open Browser And Navigate To Login Page
    [Documentation]    Open browser and navigate to login page
    Open Browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window
    Wait For Page Load

Fill Registration Form
    [Documentation]    Fill registration form with provided data
    [Arguments]    ${name}    ${email}    ${password}    ${confirm_password}=${password}    ${phone}=
    Wait For Element And Input    ${RegisterPageLocators.NAME_INPUT}    ${name}
    Wait For Element And Input    ${RegisterPageLocators.EMAIL_INPUT}    ${email}
    Wait For Element And Input    ${RegisterPageLocators.PASSWORD_INPUT}    ${password}
    Wait For Element And Input    ${RegisterPageLocators.CONFIRM_PASSWORD_INPUT}    ${confirm_password}
    Run Keyword If    '${phone}' != ''    Wait For Element And Input    ${RegisterPageLocators.PHONE_INPUT}    ${phone}

Click Register Button
    [Documentation]    Click the register button
    Wait For Element And Click    ${RegisterPageLocators.REGISTER_BUTTON}
    Wait For Page Load

Fill Login Form
    [Documentation]    Fill login form with provided credentials
    [Arguments]    ${email}    ${password}
    Wait For Element And Input    ${LoginPageLocators.EMAIL_INPUT}    ${email}
    Wait For Element And Input    ${LoginPageLocators.PASSWORD_INPUT}    ${password}

Click Login Button
    [Documentation]    Click the login button
    Wait For Element And Click    ${LoginPageLocators.LOGIN_BUTTON}
    Wait For Page Load

Setup Browser
    [Documentation]    Setup browser with common settings
    [Arguments]    ${browser}=${BROWSER}    ${headless}=${HEADLESS}

    ${options}    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys
    Run Keyword If    '${headless}' == 'true'    Call Method    ${options}    add_argument    --headless
    Call Method    ${options}    add_argument    --no-sandbox
    Call Method    ${options}    add_argument    --disable-dev-shm-usage
    Call Method    ${options}    add_argument    --disable-gpu
    Call Method    ${options}    add_argument    --window-size=${WINDOW_WIDTH},${WINDOW_HEIGHT}

    Create Webdriver    Chrome    options=${options}
    Set Window Size    ${WINDOW_WIDTH}    ${WINDOW_HEIGHT}
    Set Selenium Timeout    10 seconds
    Set Selenium Implicit Wait    5 seconds

Teardown Browser
    [Documentation]    Cleanup browser resources
    Run Keyword If Test Failed    Take Screenshot
    Close All Browsers

Login As Test User
    [Documentation]    Login with test user credentials
    [Arguments]    ${email}=${TEST_USER_EMAIL}    ${password}=${TEST_USER_PASSWORD}

    Navigate To URL    ${APP_URL}/login
    Wait For Element And Input    ${LoginPageLocators.EMAIL_INPUT}    ${email}
    Wait For Element And Input    ${LoginPageLocators.PASSWORD_INPUT}    ${password}
    Wait For Element And Click    ${LoginPageLocators.LOGIN_BUTTON}
    Wait For Page Load

Logout User
    [Documentation]    Logout current user
    Wait For Element And Click    ${HomePageLocators.USER_MENU}
    Wait For Element And Click    ${HomePageLocators.LOGOUT_LINK}
    Wait For Page Load

Navigate To Home Page
    [Documentation]    Navigate to application home page
    Navigate To URL    ${APP_URL}
    Wait For Page Load

Navigate To Menu Page
    [Documentation]    Navigate to menu page
    Navigate To URL    ${APP_URL}/menu
    Wait For Page Load

Navigate To Cart Page
    [Documentation]    Navigate to shopping cart page
    Navigate To URL    ${APP_URL}/cart
    Wait For Page Load

Navigate To Checkout Page
    [Documentation]    Navigate to checkout page
    Navigate To URL    ${APP_URL}/checkout
    Wait For Page Load

Wait For Success Message
    [Documentation]    Wait for success message to appear
    [Arguments]    ${message}
    Wait For Text To Appear    ${message}
    Verify Text Present    ${message}

Wait For Error Message
    [Documentation]    Wait for error message to appear
    [Arguments]    ${message}
    Wait For Text To Appear    ${message}
    Verify Text Present    ${message}

Verify Page Title Contains
    [Documentation]    Verify page title contains expected text
    [Arguments]    ${expected_text}
    ${title}    Get Title
    Should Contain    ${title}    ${expected_text}

Verify Current URL Contains
    [Documentation]    Verify current URL contains expected text
    [Arguments]    ${expected_text}
    ${current_url}    Get Current URL
    Should Contain    ${current_url}    ${expected_text}

Take Screenshot On Failure
    [Documentation]    Take screenshot when test fails
    Run Keyword If Test Failed    Take Screenshot

Wait For Loading To Complete
    [Documentation]    Wait for loading spinner to disappear
    Wait Until Element Is Not Visible    ${CommonLocators.LOADING_SPINNER}    timeout=30s

Verify Element Is Visible
    [Documentation]    Verify element is visible on page
    [Arguments]    ${locator}
    Wait For Element Visible    ${locator}

Verify Element Is Not Visible
    [Documentation]    Verify element is not visible on page
    [Arguments]    ${locator}
    Wait Until Element Is Not Visible    ${locator}

Clear All Form Fields
    [Documentation]    Clear all input fields on current page
    ${inputs}    Get WebElements    //input[@type='text' or @type='email' or @type='password' or @type='tel']
    FOR    ${input}    IN    @{inputs}
        Clear Element Text    ${input}
    END

Verify Form Validation
    [Documentation]    Verify form validation messages
    [Arguments]    @{expected_messages}
    FOR    ${message}    IN    @{expected_messages}
        Wait For Text To Appear    ${message}
        Verify Text Present    ${message}
    END

Wait For AJAX To Complete
    [Documentation]    Wait for AJAX requests to complete
    Wait Until Page Contains Element    //body    timeout=10s
    Wait Until Keyword Succeeds    5x    1s    Execute Javascript    return jQuery.active == 0

Scroll To Bottom Of Page
    [Documentation]    Scroll to bottom of current page
    Execute Javascript    window.scrollTo(0, document.body.scrollHeight)

Scroll To Top Of Page
    [Documentation]    Scroll to top of current page
    Execute Javascript    window.scrollTo(0, 0)

Wait For Element To Be Clickable
    [Documentation]    Wait for element to be clickable
    [Arguments]    ${locator}    ${timeout}=10s
    Wait Until Element Is Enabled    ${locator}    timeout=${timeout}

Verify Alert Message
    [Documentation]    Verify alert message content
    [Arguments]    ${expected_message}
    ${alert_text}    Get Alert Message
    Should Be Equal    ${alert_text}    ${expected_message}

Accept Alert
    [Documentation]    Accept current alert
    Handle Alert    accept

Dismiss Alert
    [Documentation]    Dismiss current alert
    Handle Alert    dismiss

Wait For Modal To Appear
    [Documentation]    Wait for modal dialog to appear
    Wait For Element Visible    ${CommonLocators.MODAL_DIALOG}

Close Modal
    [Documentation]    Close modal dialog
    Wait For Element And Click    ${CommonLocators.MODAL_CLOSE_BUTTON}

Verify Modal Is Closed
    [Documentation]    Verify modal dialog is closed
    Wait Until Element Is Not Visible    ${CommonLocators.MODAL_DIALOG}
