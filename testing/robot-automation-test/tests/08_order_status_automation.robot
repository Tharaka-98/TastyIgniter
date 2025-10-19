*** Settings ***
Documentation    Order Status Automation Tests for TastyIgniter
Library          SeleniumLibrary
Library          Collections
Library          ../libraries/common_keywords.py
Resource         ../resources/common_resources.robot
Variables        ../data/test_data.json

*** Variables ***
${ADMIN_URL}        ${APP_URL}/admin
${ORDERS_URL}       ${ADMIN_URL}/orders
${STATUS_AUTOMATION_URL}    ${ADMIN_URL}/order-status-automation
${API_URL}          ${APP_URL}/api

*** Test Cases ***
Automated Order Status Update - Pending to Confirmed
    [Documentation]    Test automated order status update from pending to confirmed
    [Tags]    automation    status    positive
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to order status automation settings
    Navigate To Status Automation Settings

    # Enable automated status updates
    Enable Automated Status Updates

    # Configure pending to confirmed automation
    Configure Status Automation    pending    confirmed    5

    # Create test order
    Create Test Order    ${orders.test_order}

    # Wait for automated status update
    Wait For Status Update    ${orders.test_order.order_id}    confirmed    10

    # Verify status update in admin panel
    Verify Order Status In Admin    ${orders.test_order.order_id}    confirmed

Automated Order Status Update - Confirmed to Preparing
    [Documentation]    Test automated order status update from confirmed to preparing
    [Tags]    automation    status    positive
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to order status automation settings
    Navigate To Status Automation Settings

    # Configure confirmed to preparing automation
    Configure Status Automation    confirmed    preparing    3

    # Create confirmed order
    Create Confirmed Order    ${orders.confirmed_order}

    # Wait for automated status update
    Wait For Status Update    ${orders.confirmed_order.order_id}    preparing    8

    # Verify status update
    Verify Order Status In Admin    ${orders.confirmed_order.order_id}    preparing

Automated Order Status Update - Preparing to Ready
    [Documentation]    Test automated order status update from preparing to ready
    [Tags]    automation    status    positive
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to order status automation settings
    Navigate To Status Automation Settings

    # Configure preparing to ready automation
    Configure Status Automation    preparing    ready    10

    # Create preparing order
    Create Preparing Order    ${orders.preparing_order}

    # Wait for automated status update
    Wait For Status Update    ${orders.preparing_order.order_id}    ready    15

    # Verify status update
    Verify Order Status In Admin    ${orders.preparing_order.order_id}    ready

Automated Order Status Update - Ready to Out for Delivery
    [Documentation]    Test automated order status update from ready to out for delivery
    [Tags]    automation    status    positive
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to order status automation settings
    Navigate To Status Automation Settings

    # Configure ready to out for delivery automation
    Configure Status Automation    ready    out_for_delivery    2

    # Create ready order with driver
    Create Ready Order With Driver    ${orders.ready_order}

    # Wait for automated status update
    Wait For Status Update    ${orders.ready_order.order_id}    out_for_delivery    5

    # Verify status update
    Verify Order Status In Admin    ${orders.ready_order.order_id}    out_for_delivery

Automated Order Status Update - Out for Delivery to Delivered
    [Documentation]    Test automated order status update from out for delivery to delivered
    [Tags]    automation    status    positive
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to order status automation settings
    Navigate To Status Automation Settings

    # Configure out for delivery to delivered automation
    Configure Status Automation    out_for_delivery    delivered    15

    # Create out for delivery order
    Create OutForDelivery Order    ${orders.out_for_delivery_order}

    # Wait for automated status update
    Wait For Status Update    ${orders.out_for_delivery_order.order_id}    delivered    20

    # Verify status update
    Verify Order Status In Admin    ${orders.out_for_delivery_order.order_id}    delivered

Bulk Order Status Automation
    [Documentation]    Test automated status updates for multiple orders
    [Tags]    automation    status    bulk    positive
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to order status automation settings
    Navigate To Status Automation Settings

    # Enable bulk automation
    Enable Bulk Status Automation

    # Configure bulk automation rules
    Configure Bulk Automation Rules    ${automation_rules.bulk_rules}

    # Create multiple test orders
    Create Multiple Test Orders    ${orders.bulk_test_orders}

    # Wait for bulk status updates
    Wait For Bulk Status Updates    ${orders.bulk_test_orders.order_ids}    ${automation_rules.expected_statuses}

    # Verify all status updates
    Verify Bulk Status Updates    ${orders.bulk_test_orders.order_ids}    ${automation_rules.expected_statuses}

Order Status Automation With Conditions
    [Documentation]    Test automated status updates with specific conditions
    [Tags]    automation    status    conditions    positive
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to order status automation settings
    Navigate To Status Automation Settings

    # Configure conditional automation
    Configure Conditional Automation    ${automation_rules.conditional_rules}

    # Create order with specific conditions
    Create Order With Conditions    ${orders.conditional_order}

    # Wait for conditional status update
    Wait For Conditional Status Update    ${orders.conditional_order.order_id}    ${automation_rules.expected_status}

    # Verify conditional status update
    Verify Conditional Status Update    ${orders.conditional_order.order_id}    ${automation_rules.expected_status}

Order Status Automation With Notifications
    [Documentation]    Test automated status updates with customer notifications
    [Tags]    automation    status    notifications    positive
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to order status automation settings
    Navigate To Status Automation Settings

    # Enable notification automation
    Enable Notification Automation

    # Configure notification settings
    Configure Notification Settings    ${notification_settings}

    # Create test order
    Create Test Order    ${orders.notification_test_order}

    # Wait for status update with notification
    Wait For Status Update With Notification    ${orders.notification_test_order.order_id}    confirmed

    # Verify notification sent
    Verify Notification Sent    ${orders.notification_test_order.customer_email}

Disable Order Status Automation
    [Documentation]    Test disabling automated status updates
    [Tags]    automation    status    negative
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to order status automation settings
    Navigate To Status Automation Settings

    # Disable automated status updates
    Disable Automated Status Updates

    # Create test order
    Create Test Order    ${orders.test_order}

    # Wait and verify no automatic status update
    Wait And Verify No Status Update    ${orders.test_order.order_id}    pending    10

Order Status Automation Error Handling
    [Documentation]    Test error handling in automated status updates
    [Tags]    automation    status    error    negative
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to order status automation settings
    Navigate To Status Automation Settings

    # Configure invalid automation rule
    Configure Invalid Automation Rule    ${automation_rules.invalid_rule}

    # Verify error message
    Verify Automation Error Message    Invalid automation rule configuration

    # Test with valid rule after error
    Configure Status Automation    pending    confirmed    5
    Verify Automation Success Message    Automation rule configured successfully

*** Keywords ***
Login As Admin User
    Open Browser    ${ADMIN_URL}    ${BROWSER}
    Maximize Browser Window
    Fill Admin Login Form    ${admin.credentials.email}    ${admin.credentials.password}
    Click Admin Login Button
    Wait For Page Load

Navigate To Status Automation Settings
    Navigate To URL    ${STATUS_AUTOMATION_URL}
    Wait For Element Visible    ${StatusAutomationLocators.AUTOMATION_SETTINGS}

Enable Automated Status Updates
    Wait For Element And Click    ${StatusAutomationLocators.ENABLE_AUTOMATION_TOGGLE}
    Wait For Success Message    Automated status updates enabled

Configure Status Automation
    [Arguments]    ${from_status}    ${to_status}    ${delay_minutes}
    Wait For Element And Click    ${StatusAutomationLocators.ADD_RULE_BUTTON}
    Wait For Element And Input    ${StatusAutomationLocators.FROM_STATUS_DROPDOWN}    ${from_status}
    Wait For Element And Input    ${StatusAutomationLocators.TO_STATUS_DROPDOWN}    ${to_status}
    Wait For Element And Input    ${StatusAutomationLocators.DELAY_INPUT}    ${delay_minutes}
    Wait For Element And Click    ${StatusAutomationLocators.SAVE_RULE_BUTTON}

Create Test Order
    [Arguments]    ${order_data}
    Navigate To URL    ${API_URL}/orders
    ${response}    Create Order Via API    ${order_data}
    Set Test Variable    ${order_id}    ${response.order_id}

Create Confirmed Order
    [Arguments]    ${order_data}
    Create Test Order    ${order_data}
    Update Order Status Via API    ${order_data.order_id}    confirmed

Create Preparing Order
    [Arguments]    ${order_data}
    Create Confirmed Order    ${order_data}
    Update Order Status Via API    ${order_data.order_id}    preparing

Create Ready Order With Driver
    [Arguments]    ${order_data}
    Create Preparing Order    ${order_data}
    Assign Driver Via API    ${order_data.order_id}    ${drivers.available_driver.id}
    Update Order Status Via API    ${order_data.order_id}    ready

Create OutForDelivery Order
    [Arguments]    ${order_data}
    Create Ready Order With Driver    ${order_data}
    Update Order Status Via API    ${order_data.order_id}    out_for_delivery

Wait For Status Update
    [Arguments]    ${order_id}    ${expected_status}    ${timeout_seconds}
    ${start_time}    Get Current Time
    WHILE    ${timeout_seconds} > 0
        ${current_status}    Get Order Status Via API    ${order_id}
        IF    '${current_status}' == '${expected_status}'
            BREAK
        END
        Sleep    2
        ${timeout_seconds}    Evaluate    ${timeout_seconds} - 2
    END
    Should Be Equal    ${current_status}    ${expected_status}

Verify Order Status In Admin
    [Arguments]    ${order_id}    ${expected_status}
    Navigate To URL    ${ORDERS_URL}
    ${status_element}    Set Variable    //tr[contains(., '${order_id}')]//span[contains(@class, 'status')]
    Wait For Text To Appear    ${expected_status}

Enable Bulk Status Automation
    Wait For Element And Click    ${StatusAutomationLocators.ENABLE_BULK_AUTOMATION_TOGGLE}
    Wait For Success Message    Bulk automation enabled

Configure Bulk Automation Rules
    [Arguments]    ${rules}
    FOR    ${rule}    IN    @{rules}
        Configure Status Automation    ${rule.from_status}    ${rule.to_status}    ${rule.delay}
    END

Create Multiple Test Orders
    [Arguments]    ${orders_data}
    FOR    ${order}    IN    @{orders_data}
        Create Test Order    ${order}
    END

Wait For Bulk Status Updates
    [Arguments]    ${order_ids}    ${expected_statuses}
    FOR    ${i}    IN RANGE    ${order_ids.__len__()}
        Wait For Status Update    ${order_ids[${i}]}    ${expected_statuses[${i}]}    15
    END

Verify Bulk Status Updates
    [Arguments]    ${order_ids}    ${expected_statuses}
    FOR    ${i}    IN RANGE    ${order_ids.__len__()}
        Verify Order Status In Admin    ${order_ids[${i}]}    ${expected_statuses[${i}]}
    END

Configure Conditional Automation
    [Arguments]    ${rules}
    Wait For Element And Click    ${StatusAutomationLocators.CONDITIONAL_RULES_TAB}
    FOR    ${rule}    IN    @{rules}
        Configure Conditional Rule    ${rule}
    END

Configure Conditional Rule
    [Arguments]    ${rule}
    Wait For Element And Click    ${StatusAutomationLocators.ADD_CONDITIONAL_RULE_BUTTON}
    Wait For Element And Input    ${StatusAutomationLocators.CONDITION_INPUT}    ${rule.condition}
    Wait For Element And Input    ${StatusAutomationLocators.ACTION_INPUT}    ${rule.action}
    Wait For Element And Click    ${StatusAutomationLocators.SAVE_CONDITIONAL_RULE_BUTTON}

Create Order With Conditions
    [Arguments]    ${order_data}
    Create Test Order    ${order_data}
    Set Order Conditions Via API    ${order_data.order_id}    ${order_data.conditions}

Wait For Conditional Status Update
    [Arguments]    ${order_id}    ${expected_status}
    Wait For Status Update    ${order_id}    ${expected_status}    10

Verify Conditional Status Update
    [Arguments]    ${order_id}    ${expected_status}
    Verify Order Status In Admin    ${order_id}    ${expected_status}

Enable Notification Automation
    Wait For Element And Click    ${StatusAutomationLocators.ENABLE_NOTIFICATIONS_TOGGLE}
    Wait For Success Message    Notification automation enabled

Configure Notification Settings
    [Arguments]    ${settings}
    Wait For Element And Input    ${StatusAutomationLocators.NOTIFICATION_EMAIL}    ${settings.email}
    Wait For Element And Input    ${StatusAutomationLocators.NOTIFICATION_SMS}    ${settings.sms}
    Wait For Element And Click    ${StatusAutomationLocators.SAVE_NOTIFICATION_SETTINGS}

Create Order With Notification
    [Arguments]    ${order_data}
    Create Test Order    ${order_data}

Wait For Status Update With Notification
    [Arguments]    ${order_id}    ${expected_status}
    Wait For Status Update    ${order_id}    ${expected_status}    10
    Wait For Notification Sent    ${order_id}

Verify Notification Sent
    [Arguments]    ${customer_email}
    Wait For Text To Appear    Notification sent to ${customer_email}

Disable Automated Status Updates
    Wait For Element And Click    ${StatusAutomationLocators.DISABLE_AUTOMATION_TOGGLE}
    Wait For Success Message    Automated status updates disabled

Wait And Verify No Status Update
    [Arguments]    ${order_id}    ${initial_status}    ${timeout_seconds}
    ${start_time}    Get Current Time
    WHILE    ${timeout_seconds} > 0
        ${current_status}    Get Order Status Via API    ${order_id}
        Should Be Equal    ${current_status}    ${initial_status}
        Sleep    2
        ${timeout_seconds}    Evaluate    ${timeout_seconds} - 2
    END

Configure Invalid Automation Rule
    [Arguments]    ${rule}
    Wait For Element And Click    ${StatusAutomationLocators.ADD_RULE_BUTTON}
    Wait For Element And Input    ${StatusAutomationLocators.FROM_STATUS_DROPDOWN}    ${rule.from_status}
    Wait For Element And Input    ${StatusAutomationLocators.TO_STATUS_DROPDOWN}    ${rule.to_status}
    Wait For Element And Input    ${StatusAutomationLocators.DELAY_INPUT}    ${rule.invalid_delay}
    Wait For Element And Click    ${StatusAutomationLocators.SAVE_RULE_BUTTON}

Verify Automation Error Message
    [Arguments]    ${error_message}
    Wait For Text To Appear    ${error_message}

Configure Status Automation
    [Arguments]    ${from_status}    ${to_status}    ${delay_minutes}
    Wait For Element And Click    ${StatusAutomationLocators.ADD_RULE_BUTTON}
    Wait For Element And Input    ${StatusAutomationLocators.FROM_STATUS_DROPDOWN}    ${from_status}
    Wait For Element And Input    ${StatusAutomationLocators.TO_STATUS_DROPDOWN}    ${to_status}
    Wait For Element And Input    ${StatusAutomationLocators.DELAY_INPUT}    ${delay_minutes}
    Wait For Element And Click    ${StatusAutomationLocators.SAVE_RULE_BUTTON}

Verify Automation Success Message
    [Arguments]    ${success_message}
    Wait For Text To Appear    ${success_message}

Fill Admin Login Form
    [Arguments]    ${email}    ${password}
    Wait For Element And Input    ${AdminPageLocators.EMAIL_INPUT}    ${email}
    Wait For Element And Input    ${AdminPageLocators.PASSWORD_INPUT}    ${password}

Click Admin Login Button
    Wait For Element And Click    ${AdminPageLocators.LOGIN_BUTTON}
    Wait For Page Load
