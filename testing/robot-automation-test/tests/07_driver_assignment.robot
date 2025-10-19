*** Settings ***
Documentation    Driver Assignment Tests for TastyIgniter
Library          SeleniumLibrary
Library          Collections
Library          ../libraries/common_keywords.py
Resource         ../resources/common_resources.robot
Variables        ../data/test_data.json

*** Variables ***
${ADMIN_URL}        ${APP_URL}/admin
${ORDERS_URL}       ${ADMIN_URL}/orders
${DRIVERS_URL}      ${ADMIN_URL}/drivers
${ASSIGN_DRIVER_URL}    ${ADMIN_URL}/orders/assign-driver

*** Test Cases ***
Manual Driver Assignment
    [Documentation]    Test manual assignment of driver to order
    [Tags]    driver    assignment    admin    positive
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to orders page
    Navigate To Orders Page

    # Select an order for driver assignment
    Select Order For Assignment    ${orders.pending_order.order_id}

    # Open driver assignment modal
    Open Driver Assignment Modal

    # Select available driver
    Select Available Driver    ${drivers.available_driver.name}

    # Confirm driver assignment
    Confirm Driver Assignment

    # Verify driver assignment success
    Verify Driver Assignment Success    ${drivers.available_driver.name}

    # Verify order status updated
    Verify Order Status Updated    assigned

Assign Driver To Multiple Orders
    [Documentation]    Test assigning driver to multiple orders
    [Tags]    driver    assignment    admin    positive
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to orders page
    Navigate To Orders Page

    # Select multiple orders
    Select Multiple Orders    ${orders.batch_orders.order_ids}

    # Open bulk driver assignment
    Open Bulk Driver Assignment

    # Select driver for all orders
    Select Driver For Bulk Assignment    ${drivers.available_driver.name}

    # Confirm bulk assignment
    Confirm Bulk Driver Assignment

    # Verify all orders assigned
    Verify Bulk Driver Assignment Success    ${drivers.available_driver.name}    ${orders.batch_orders.order_ids}

Driver Assignment With Unavailable Driver
    [Documentation]    Test driver assignment with unavailable driver
    [Tags]    driver    assignment    admin    negative
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to orders page
    Navigate To Orders Page

    # Select order for assignment
    Select Order For Assignment    ${orders.pending_order.order_id}

    # Open driver assignment modal
    Open Driver Assignment Modal

    # Try to select unavailable driver
    Select Unavailable Driver    ${drivers.unavailable_driver.name}

    # Verify error message
    Verify Driver Assignment Error    Driver is not available

Driver Assignment With No Available Drivers
    [Documentation]    Test driver assignment when no drivers are available
    [Tags]    driver    assignment    admin    negative
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to orders page
    Navigate To Orders Page

    # Select order for assignment
    Select Order For Assignment    ${orders.pending_order.order_id}

    # Open driver assignment modal
    Open Driver Assignment Modal

    # Verify no drivers available message
    Verify No Drivers Available Message

Reassign Driver To Different Order
    [Documentation]    Test reassigning driver from one order to another
    [Tags]    driver    assignment    admin    positive
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to orders page
    Navigate To Orders Page

    # Find order with assigned driver
    Select Order With Assigned Driver    ${orders.assigned_order.order_id}

    # Reassign to different driver
    Reassign Driver    ${drivers.available_driver2.name}

    # Verify reassignment success
    Verify Driver Reassignment Success    ${drivers.available_driver2.name}

View Driver Assignment History
    [Documentation]    Test viewing driver assignment history
    [Tags]    driver    assignment    admin    positive
    [Setup]    Login As Admin User
    [Teardown]    Close Browser

    # Navigate to driver assignment history
    Navigate To Driver Assignment History

    # Verify assignment history is displayed
    Verify Assignment History Displayed

    # Filter by driver
    Filter Assignment History By Driver    ${drivers.available_driver.name}

    # Verify filtered results
    Verify Filtered Assignment History    ${drivers.available_driver.name}

*** Keywords ***
Login As Admin User
    Open Browser    ${ADMIN_URL}    ${BROWSER}
    Maximize Browser Window
    Fill Admin Login Form    ${admin.credentials.email}    ${admin.credentials.password}
    Click Admin Login Button
    Wait For Page Load

Navigate To Orders Page
    Navigate To URL    ${ORDERS_URL}
    Wait For Element Visible    ${AdminPageLocators.ORDERS_MENU}

Select Order For Assignment
    [Arguments]    ${order_id}
    ${order_row}    Set Variable    //tr[contains(., '${order_id}')]
    Wait For Element Visible    ${order_row}
    Wait For Element And Click    ${order_row}//button[contains(text(), 'Assign Driver')]

Open Driver Assignment Modal
    Wait For Element Visible    ${DriverAssignmentLocators.ASSIGNMENT_MODAL}
    Wait For Element Visible    ${DriverAssignmentLocators.DRIVER_LIST}

Select Available Driver
    [Arguments]    ${driver_name}
    ${driver_option}    Set Variable    //div[contains(@class, 'driver-option') and contains(., '${driver_name}')]
    Wait For Element And Click    ${driver_option}

Confirm Driver Assignment
    Wait For Element And Click    ${DriverAssignmentLocators.CONFIRM_ASSIGNMENT_BUTTON}
    Wait For Success Message    Driver assigned successfully

Verify Driver Assignment Success
    [Arguments]    ${driver_name}
    Wait For Text To Appear    Driver: ${driver_name}
    Wait For Text To Appear    Status: Assigned

Verify Order Status Updated
    [Arguments]    ${status}
    Wait For Text To Appear    Status: ${status}

Select Multiple Orders
    [Arguments]    ${order_ids}
    FOR    ${order_id}    IN    @{order_ids}
        ${checkbox}    Set Variable    //tr[contains(., '${order_id}')]//input[@type='checkbox']
        Wait For Element And Click    ${checkbox}
    END

Open Bulk Driver Assignment
    Wait For Element And Click    ${DriverAssignmentLocators.BULK_ASSIGN_BUTTON}
    Wait For Element Visible    ${DriverAssignmentLocators.BULK_ASSIGNMENT_MODAL}

Select Driver For Bulk Assignment
    [Arguments]    ${driver_name}
    ${driver_option}    Set Variable    //div[contains(@class, 'driver-option') and contains(., '${driver_name}')]
    Wait For Element And Click    ${driver_option}

Confirm Bulk Driver Assignment
    Wait For Element And Click    ${DriverAssignmentLocators.CONFIRM_BULK_ASSIGNMENT_BUTTON}
    Wait For Success Message    Drivers assigned to selected orders

Verify Bulk Driver Assignment Success
    [Arguments]    ${driver_name}    ${order_ids}
    FOR    ${order_id}    IN    @{order_ids}
        Wait For Text To Appear    ${order_id}: ${driver_name}
    END

Select Unavailable Driver
    [Arguments]    ${driver_name}
    ${driver_option}    Set Variable    //div[contains(@class, 'driver-option') and contains(., '${driver_name}')]
    Wait For Element And Click    ${driver_option}

Verify Driver Assignment Error
    [Arguments]    ${error_message}
    Wait For Text To Appear    ${error_message}

Verify No Drivers Available Message
    Wait For Text To Appear    No drivers available

Select Order With Assigned Driver
    [Arguments]    ${order_id}
    ${order_row}    Set Variable    //tr[contains(., '${order_id}')]
    Wait For Element Visible    ${order_row}
    Wait For Element And Click    ${order_row}//button[contains(text(), 'Reassign Driver')]

Reassign Driver
    [Arguments]    ${driver_name}
    Wait For Element Visible    ${DriverAssignmentLocators.REASSIGNMENT_MODAL}
    ${driver_option}    Set Variable    //div[contains(@class, 'driver-option') and contains(., '${driver_name}')]
    Wait For Element And Click    ${driver_option}
    Wait For Element And Click    ${DriverAssignmentLocators.CONFIRM_REASSIGNMENT_BUTTON}

Verify Driver Reassignment Success
    [Arguments]    ${driver_name}
    Wait For Text To Appear    Driver reassigned to ${driver_name}

Navigate To Driver Assignment History
    Navigate To URL    ${ADMIN_URL}/driver-assignments
    Wait For Page Load

Verify Assignment History Displayed
    Wait For Element Visible    ${DriverAssignmentLocators.ASSIGNMENT_HISTORY_TABLE}

Filter Assignment History By Driver
    [Arguments]    ${driver_name}
    Wait For Element And Input    ${DriverAssignmentLocators.DRIVER_FILTER}    ${driver_name}
    Wait For Element And Click    ${DriverAssignmentLocators.APPLY_FILTER_BUTTON}

Verify Filtered Assignment History
    [Arguments]    ${driver_name}
    Wait For Text To Appear    ${driver_name}

Fill Admin Login Form
    [Arguments]    ${email}    ${password}
    Wait For Element And Input    ${AdminPageLocators.EMAIL_INPUT}    ${email}
    Wait For Element And Input    ${AdminPageLocators.PASSWORD_INPUT}    ${password}

Click Admin Login Button
    Wait For Element And Click    ${AdminPageLocators.LOGIN_BUTTON}
    Wait For Page Load
