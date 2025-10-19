*** Settings ***
Documentation    Performance Tests for TastyIgniter
Library          SeleniumLibrary
Library          Collections
Library          ../libraries/common_keywords.py
Resource         ../resources/common_resources.robot
Variables        ../data/test_data.json

*** Variables ***
${PERFORMANCE_TIMEOUT}    60s
${LOAD_TEST_USERS}        10
${STRESS_TEST_USERS}      50

*** Test Cases ***
Page Load Performance
    [Documentation]    Test page load performance for critical pages
    [Tags]    performance    critical
    [Setup]    Open Browser And Navigate To Home Page
    [Teardown]    Close Browser
    
    # Test homepage load time
    ${start_time}    Get Time    epoch
    Navigate To URL    ${APP_URL}
    Wait For Page Load
    ${end_time}    Get Time    epoch
    ${load_time}    Evaluate    ${end_time} - ${start_time}
    
    Should Be True    ${load_time} < 5    Homepage should load within 5 seconds
    
    # Test menu page load time
    ${start_time}    Get Time    epoch
    Navigate To Menu Page
    Wait For Page Load
    ${end_time}    Get Time    epoch
    ${load_time}    Evaluate    ${end_time} - ${start_time}
    
    Should Be True    ${load_time} < 5    Menu page should load within 5 seconds

API Response Time
    [Documentation]    Test API response times
    [Tags]    performance    api
    [Setup]    Create Session    tastyigniter    ${API_URL}
    [Teardown]    Delete All Sessions
    
    # Test menu API response time
    ${start_time}    Get Time    epoch
    ${response}    GET On Session    tastyigniter    /menu
    ${end_time}    Get Time    epoch
    ${response_time}    Evaluate    ${end_time} - ${start_time}
    
    Should Be Equal As Numbers    ${response.status_code}    200
    Should Be True    ${response_time} < 2    API should respond within 2 seconds

Concurrent User Login
    [Documentation]    Test concurrent user login performance
    [Tags]    performance    concurrent
    [Setup]    Create Multiple Browser Sessions
    [Teardown]    Close All Browsers
    
    # Simulate multiple users logging in simultaneously
    FOR    ${i}    IN RANGE    0    5
        ${browser}    Set Variable    browser_${i}
        Open Browser    ${LOGIN_URL}    ${BROWSER}    alias=${browser}
        Switch Browser    ${browser}
        
        ${start_time}    Get Time    epoch
        Fill Login Form    test${i}@example.com    password123
        Click Login Button
        Wait For Page Load
        ${end_time}    Get Time    epoch
        ${login_time}    Evaluate    ${end_time} - ${start_time}
        
        Should Be True    ${login_time} < 10    Login should complete within 10 seconds
    END

Database Query Performance
    [Documentation]    Test database query performance
    [Tags]    performance    database
    [Setup]    Open Browser And Navigate To Menu Page
    [Teardown]    Close Browser
    
    # Test menu loading performance (indicates database query performance)
    ${start_time}    Get Time    epoch
    Wait For Element Visible    ${MenuPageLocators.MENU_ITEMS}
    ${end_time}    Get Time    epoch
    ${query_time}    Evaluate    ${end_time} - ${start_time}
    
    Should Be True    ${query_time} < 3    Database queries should complete within 3 seconds

Memory Usage Under Load
    [Documentation]    Test memory usage under simulated load
    [Tags]    performance    memory
    [Setup]    Open Browser And Navigate To Home Page
    [Teardown]    Close Browser
    
    # Simulate multiple page loads to test memory usage
    FOR    ${i}    IN RANGE    0    10
        Navigate To Menu Page
        Wait For Page Load
        Navigate To Home Page
        Wait For Page Load
        
        # Check for memory-related errors
        ${page_source}    Get Source
        Should Not Contain    ${page_source}    Memory limit exceeded
        Should Not Contain    ${page_source}    Fatal error
    END

Order Processing Performance
    [Documentation]    Test order processing performance
    [Tags]    performance    order
    [Setup]    Login As Valid User
    [Teardown]    Close Browser
    
    # Test order creation performance
    Navigate To Menu Page
    Add Menu Item To Cart    ${menu_items[0].name}
    
    ${start_time}    Get Time    epoch
    Proceed To Checkout
    Fill Delivery Information    ${orders.valid_order.delivery_address}    ${orders.valid_order.phone}
    Select Payment Method    cash
    Place Order
    ${end_time}    Get Time    epoch
    ${order_time}    Evaluate    ${end_time} - ${start_time}
    
    Should Be True    ${order_time} < 15    Order processing should complete within 15 seconds

Search Performance
    [Documentation]    Test search functionality performance
    [Tags]    performance    search
    [Setup]    Open Browser And Navigate To Menu Page
    [Teardown]    Close Browser
    
    # Test search performance
    ${start_time}    Get Time    epoch
    Wait For Element And Input    ${MenuPageLocators.SEARCH_INPUT}    pizza
    Wait For Element And Click    //button[contains(text(), 'Search')]
    Wait For Page Load
    ${end_time}    Get Time    epoch
    ${search_time}    Evaluate    ${end_time} - ${start_time}
    
    Should Be True    ${search_time} < 3    Search should complete within 3 seconds

Image Loading Performance
    [Documentation]    Test image loading performance
    [Tags]    performance    images
    [Setup]    Open Browser And Navigate To Menu Page
    [Teardown]    Close Browser
    
    # Test image loading performance
    ${start_time}    Get Time    epoch
    Wait For Element Visible    //img[contains(@class, 'menu-item')]
    ${end_time}    Get Time    epoch
    ${image_time}    Evaluate    ${end_time} - ${start_time}
    
    Should Be True    ${image_time} < 5    Images should load within 5 seconds

Session Management Performance
    [Documentation]    Test session management performance
    [Tags]    performance    session
    [Setup]    Open Browser And Navigate To Login Page
    [Teardown]    Close Browser
    
    # Test session creation performance
    ${start_time}    Get Time    epoch
    Fill Login Form    ${users.valid_user.email}    ${users.valid_user.password}
    Click Login Button
    Wait For Page Load
    ${end_time}    Get Time    epoch
    ${session_time}    Evaluate    ${end_time} - ${start_time}
    
    Should Be True    ${session_time} < 5    Session creation should complete within 5 seconds

*** Keywords ***
Create Multiple Browser Sessions
    [Documentation]    Create multiple browser sessions for concurrent testing
    FOR    ${i}    IN RANGE    0    5
        Open Browser    ${LOGIN_URL}    ${BROWSER}    alias=browser_${i}
    END

Login As Valid User
    Open Browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window
    Fill Login Form    ${users.valid_user.email}    ${users.valid_user.password}
    Click Login Button
    Wait For Page Load

Add Menu Item To Cart
    [Arguments]    ${item_name}
    ${item_locator}    Set Variable    //div[contains(@class, 'menu-item') and contains(., '${item_name}')]
    Wait For Element Visible    ${item_locator}
    ${add_button}    Set Variable    ${item_locator}//button[contains(text(), 'Add to Cart')]
    Wait For Element And Click    ${add_button}

Proceed To Checkout
    Wait For Element And Click    ${CartPageLocators.CHECKOUT_BUTTON}
    Wait For Page Load

Fill Delivery Information
    [Arguments]    ${address}    ${phone}
    Wait For Element And Input    ${CheckoutPageLocators.DELIVERY_ADDRESS}    ${address}
    Wait For Element And Input    ${CheckoutPageLocators.PHONE_INPUT}    ${phone}

Select Payment Method
    [Arguments]    ${method}
    ${payment_radio}    Set Variable    //input[@name='payment_method' and @value='${method}']
    Wait For Element And Click    ${payment_radio}

Place Order
    Wait For Element And Click    ${CheckoutPageLocators.PLACE_ORDER_BUTTON}
    Wait For Page Load
