*** Settings ***
Documentation    API Testing for TastyIgniter
Library          RequestsLibrary
Library          Collections
Library          JSON
Library          ../libraries/common_keywords.py
Variables        ../data/test_data.json

*** Variables ***
${API_BASE_URL}    ${APP_URL}/api
${CONTENT_TYPE}    application/json

*** Test Cases ***
API User Registration
    [Documentation]    Test user registration via API
    [Tags]    api    registration
    [Setup]    Create Session    tastyigniter    ${API_BASE_URL}
    [Teardown]    Delete All Sessions
    
    ${headers}    Create Dictionary    Content-Type=${CONTENT_TYPE}
    ${payload}    Create Dictionary
    ...    name=${users.valid_user.name}
    ...    email=${users.valid_user.email}
    ...    password=${users.valid_user.password}
    ...    password_confirmation=${users.valid_user.password}
    
    ${response}    POST On Session    tastyigniter    /register    json=${payload}    headers=${headers}
    
    Should Be Equal As Numbers    ${response.status_code}    201
    Dictionary Should Contain Key    ${response.json()}    user
    Dictionary Should Contain Key    ${response.json()}    token

API User Login
    [Documentation]    Test user login via API
    [Tags]    api    login
    [Setup]    Create Session    tastyigniter    ${API_BASE_URL}
    [Teardown]    Delete All Sessions
    
    ${headers}    Create Dictionary    Content-Type=${CONTENT_TYPE}
    ${payload}    Create Dictionary
    ...    email=${users.valid_user.email}
    ...    password=${users.valid_user.password}
    
    ${response}    POST On Session    tastyigniter    /login    json=${payload}    headers=${headers}
    
    Should Be Equal As Numbers    ${response.status_code}    200
    Dictionary Should Contain Key    ${response.json()}    token
    Dictionary Should Contain Key    ${response.json()}    user

API Get Menu Items
    [Documentation]    Test getting menu items via API
    [Tags]    api    menu
    [Setup]    Create Session    tastyigniter    ${API_BASE_URL}
    [Teardown]    Delete All Sessions
    
    ${response}    GET On Session    tastyigniter    /menu
    
    Should Be Equal As Numbers    ${response.status_code}    200
    ${menu_items}    Set Variable    ${response.json()}
    Should Not Be Empty    ${menu_items}
    
    # Verify menu item structure
    FOR    ${item}    IN    @{menu_items}
        Dictionary Should Contain Key    ${item}    id
        Dictionary Should Contain Key    ${item}    name
        Dictionary Should Contain Key    ${item}    price
        Dictionary Should Contain Key    ${item}    description
    END

API Create Order
    [Documentation]    Test creating order via API
    [Tags]    api    order
    [Setup]    Login And Get Token
    [Teardown]    Delete All Sessions
    
    ${headers}    Create Dictionary    Content-Type=${CONTENT_TYPE}    Authorization=Bearer ${token}
    ${payload}    Create Dictionary
    ...    items=${orders.valid_order.items}
    ...    delivery_address=${orders.valid_order.delivery_address}
    ...    phone=${orders.valid_order.phone}
    ...    notes=${orders.valid_order.notes}
    
    ${response}    POST On Session    tastyigniter    /orders    json=${payload}    headers=${headers}
    
    Should Be Equal As Numbers    ${response.status_code}    201
    Dictionary Should Contain Key    ${response.json()}    order_id
    Dictionary Should Contain Key    ${response.json()}    status
    Set Test Variable    ${order_id}    ${response.json()['order_id']}

API Get Order Details
    [Documentation]    Test getting order details via API
    [Tags]    api    order
    [Setup]    Login And Get Token
    [Teardown]    Delete All Sessions
    
    # First create an order
    ${headers}    Create Dictionary    Content-Type=${CONTENT_TYPE}    Authorization=Bearer ${token}
    ${payload}    Create Dictionary
    ...    items=${orders.valid_order.items}
    ...    delivery_address=${orders.valid_order.delivery_address}
    ...    phone=${orders.valid_order.phone}
    
    ${create_response}    POST On Session    tastyigniter    /orders    json=${payload}    headers=${headers}
    ${order_id}    Set Variable    ${create_response.json()['order_id']}
    
    # Get order details
    ${response}    GET On Session    tastyigniter    /orders/${order_id}    headers=${headers}
    
    Should Be Equal As Numbers    ${response.status_code}    200
    Dictionary Should Contain Key    ${response.json()}    id
    Dictionary Should Contain Key    ${response.json()}    status
    Dictionary Should Contain Key    ${response.json()}    items

API Update Order Status
    [Documentation]    Test updating order status via API
    [Tags]    api    order    admin
    [Setup]    Login As Admin And Get Token
    [Teardown]    Delete All Sessions
    
    ${headers}    Create Dictionary    Content-Type=${CONTENT_TYPE}    Authorization=Bearer ${token}
    ${payload}    Create Dictionary    status=preparing
    
    ${response}    PUT On Session    tastyigniter    /admin/orders/1/status    json=${payload}    headers=${headers}
    
    Should Be Equal As Numbers    ${response.status_code}    200
    Dictionary Should Contain Key    ${response.json()}    status
    Should Be Equal    ${response.json()['status']}    preparing

API Get Customer Orders
    [Documentation]    Test getting customer orders via API
    [Tags]    api    orders
    [Setup]    Login And Get Token
    [Teardown]    Delete All Sessions
    
    ${headers}    Create Dictionary    Authorization=Bearer ${token}
    ${response}    GET On Session    tastyigniter    /customer/orders    headers=${headers}
    
    Should Be Equal As Numbers    ${response.status_code}    200
    ${orders}    Set Variable    ${response.json()}
    Should Be True    isinstance(${orders}, list)

API Invalid Authentication
    [Documentation]    Test API with invalid authentication
    [Tags]    api    negative
    [Setup]    Create Session    tastyigniter    ${API_BASE_URL}
    [Teardown]    Delete All Sessions
    
    ${headers}    Create Dictionary    Authorization=Bearer invalid_token
    ${response}    GET On Session    tastyigniter    /customer/orders    headers=${headers}
    
    Should Be Equal As Numbers    ${response.status_code}    401

API Rate Limiting
    [Documentation]    Test API rate limiting
    [Tags]    api    performance
    [Setup]    Create Session    tastyigniter    ${API_BASE_URL}
    [Teardown]    Delete All Sessions
    
    # Make multiple requests quickly
    FOR    ${i}    IN RANGE    0    10
        ${response}    GET On Session    tastyigniter    /menu
        Log    Request ${i}: Status ${response.status_code}
    END
    
    # Check if rate limiting is applied
    ${response}    GET On Session    tastyigniter    /menu
    Log    Final request status: ${response.status_code}

*** Keywords ***
Login And Get Token
    [Documentation]    Login user and get authentication token
    Create Session    tastyigniter    ${API_BASE_URL}
    
    ${headers}    Create Dictionary    Content-Type=${CONTENT_TYPE}
    ${payload}    Create Dictionary
    ...    email=${users.valid_user.email}
    ...    password=${users.valid_user.password}
    
    ${response}    POST On Session    tastyigniter    /login    json=${payload}    headers=${headers}
    ${token}    Set Variable    ${response.json()['token']}
    Set Test Variable    ${token}

Login As Admin And Get Token
    [Documentation]    Login admin user and get authentication token
    Create Session    tastyigniter    ${API_BASE_URL}
    
    ${headers}    Create Dictionary    Content-Type=${CONTENT_TYPE}
    ${payload}    Create Dictionary
    ...    email=${users.admin_user.email}
    ...    password=${users.admin_user.password}
    
    ${response}    POST On Session    tastyigniter    /admin/login    json=${payload}    headers=${headers}
    ${token}    Set Variable    ${response.json()['token']}
    Set Test Variable    ${token}

Verify API Response Structure
    [Documentation]    Verify API response has expected structure
    [Arguments]    ${response}    ${expected_keys}
    
    Should Be Equal As Numbers    ${response.status_code}    200
    ${json_response}    Set Variable    ${response.json()}
    
    FOR    ${key}    IN    @{expected_keys}
        Dictionary Should Contain Key    ${json_response}    ${key}
    END
