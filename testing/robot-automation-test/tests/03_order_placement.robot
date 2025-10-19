*** Settings ***
Documentation    Order Placement Tests for TastyIgniter
Library          SeleniumLibrary
Library          Collections
Library          RequestsLibrary
Resource         ../resources/variables.robot
Resource         ../resources/locators.robot
Variables        ../data/test_data.json

*** Test Cases ***
Complete Order Placement
    [Documentation]    Test complete order placement flow
    [Tags]    order    positive    e2e
    [Setup]    Login As Valid User
    [Teardown]    Close Browser

    # Navigate to menu page
    Navigate To Menu Page

    # Add items to cart
    Add Menu Item To Cart    ${menu_items[0].name}
    Add Menu Item To Cart    ${menu_items[1].name}

    # Verify items in cart
    Navigate To Cart Page
    Verify Cart Contains Items    2

    # Proceed to checkout
    Proceed To Checkout

    # Fill delivery information
    Fill Delivery Information    ${orders.valid_order.delivery_address}    ${orders.valid_order.phone}

    # Select payment method
    Select Payment Method    card

    # Fill payment details
    Fill Payment Details    ${payment.card_number}    ${payment.expiry_month}    ${payment.expiry_year}    ${payment.cvv}    ${payment.cardholder_name}

    # Place order
    Place Order

    # Verify order confirmation
    Verify Order Confirmation

Add Single Item To Cart
    [Documentation]    Test adding single item to cart
    [Tags]    order    positive
    [Setup]    Login As Valid User
    [Teardown]    Close Browser

    # Navigate to menu page
    Navigate To Menu Page

    # Add item to cart
    Add Menu Item To Cart    ${menu_items[0].name}

    # Verify item in cart
    Navigate To Cart Page
    Verify Cart Contains Items    1
    Verify Cart Item Details    ${menu_items[0].name}    ${menu_items[0].price}

Update Cart Item Quantity
    [Documentation]    Test updating cart item quantity
    [Tags]    order    positive
    [Setup]    Login As Valid User And Add Item To Cart
    [Teardown]    Close Browser

    # Update item quantity
    Update Cart Item Quantity    ${menu_items[0].name}    3

    # Verify updated quantity
    Verify Cart Item Quantity    ${menu_items[0].name}    3

Remove Item From Cart
    [Documentation]    Test removing item from cart
    [Tags]    order    positive
    [Setup]    Login As Valid User And Add Item To Cart
    [Teardown]    Close Browser

    # Remove item from cart
    Remove Item From Cart    ${menu_items[0].name}

    # Verify cart is empty
    Verify Cart Is Empty

Order With Invalid Payment Details
    [Documentation]    Test order placement with invalid payment details
    [Tags]    order    negative
    [Setup]    Login As Valid User And Add Item To Cart
    [Teardown]    Close Browser

    # Proceed to checkout
    Proceed To Checkout

    # Fill delivery information
    Fill Delivery Information    ${orders.valid_order.delivery_address}    ${orders.valid_order.phone}

    # Select payment method
    Select Payment Method    card

    # Fill invalid payment details
    Fill Payment Details    1234567890123456    13    2020    999    Invalid Name

    # Attempt to place order
    Place Order

    # Verify payment error
    Wait For Error Message    Invalid payment details

Order With Empty Delivery Address
    [Documentation]    Test order placement with empty delivery address
    [Tags]    order    negative
    [Setup]    Login As Valid User And Add Item To Cart
    [Teardown]    Close Browser

    # Proceed to checkout
    Proceed To Checkout

    # Submit with empty delivery address
    Place Order

    # Verify validation error
    Wait For Error Message    Delivery address is required

Order With Delivery Notes
    [Documentation]    Test order placement with delivery notes
    [Tags]    order    positive
    [Setup]    Login As Valid User
    [Teardown]    Close Browser

    # Add item to cart and proceed to checkout
    Navigate To Menu Page
    Add Menu Item To Cart    ${menu_items[0].name}
    Proceed To Checkout

    # Fill delivery information with notes
    Fill Delivery Information    ${orders.valid_order.delivery_address}    ${orders.valid_order.phone}
    Add Delivery Notes    ${orders.valid_order.notes}

    # Complete order with cash payment
    Select Payment Method    cash
    Place Order

    # Verify order confirmation with notes
    Verify Order Confirmation
    Verify Order Contains Notes    ${orders.valid_order.notes}

*** Keywords ***
Fill Login Form
    [Arguments]    ${email}    ${password}
    Wait Until Element Is Visible    ${LOGIN_EMAIL_INPUT}
    Input Text    ${LOGIN_EMAIL_INPUT}    ${email}
    Wait Until Element Is Visible    ${LOGIN_PASSWORD_INPUT}
    Input Text    ${LOGIN_PASSWORD_INPUT}    ${password}

Click Login Button
    Wait Until Element Is Visible    ${LOGIN_BUTTON}
    Click Element    ${LOGIN_BUTTON}

Login As Valid User
    Open Browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window
    Fill Login Form    ${users.valid_user.email}    ${users.valid_user.password}
    Click Login Button
    Wait Until Page Contains Element    //body

Login As Valid User And Add Item To Cart
    Login As Valid User
    Navigate To Menu Page
    Add Menu Item To Cart    ${menu_items[0].name}

Navigate To Menu Page
    Go To    ${MENU_URL}
    Wait Until Element Is Visible    ${MENU_ITEMS}

Navigate To Cart Page
    Go To    ${CART_URL}
    Wait Until Page Contains Element    //body

Add Menu Item To Cart
    [Arguments]    ${item_name}
    ${item_locator}    Set Variable    //div[contains(@class, 'menu-item') and contains(., '${item_name}')]
    Wait Until Element Is Visible    ${item_locator}
    ${add_button}    Set Variable    ${item_locator}//button[contains(text(), 'Add to Cart')]
    Wait Until Element Is Visible    ${add_button}
    Click Element    ${add_button}
    Wait Until Page Contains    Added to cart

Verify Cart Contains Items
    [Arguments]    ${expected_count}
    ${item_count}    Get Element Count    ${CART_ITEMS}
    Should Be Equal As Numbers    ${item_count}    ${expected_count}

Verify Cart Item Details
    [Arguments]    ${item_name}    ${expected_price}
    Wait Until Element Is Visible    //div[contains(@class, 'cart-item') and contains(., '${item_name}')]
    Wait Until Element Is Visible    //div[contains(@class, 'cart-item') and contains(., '${expected_price}')]

Update Cart Item Quantity
    [Arguments]    ${item_name}    ${new_quantity}
    ${quantity_input}    Set Variable    //div[contains(@class, 'cart-item') and contains(., '${item_name}')]//input[@type='number']
    Clear Element Text    ${quantity_input}
    Input Text    ${quantity_input}    ${new_quantity}
    Wait Until Element Is Visible    ${UPDATE_BUTTON}
    Click Element    ${UPDATE_BUTTON}

Verify Cart Item Quantity
    [Arguments]    ${item_name}    ${expected_quantity}
    ${quantity_input}    Set Variable    //div[contains(@class, 'cart-item') and contains(., '${item_name}')]//input[@type='number']
    ${actual_quantity}    Get Element Attribute    ${quantity_input}    value
    Should Be Equal As Numbers    ${actual_quantity}    ${expected_quantity}

Remove Item From Cart
    [Arguments]    ${item_name}
    ${remove_button}    Set Variable    //div[contains(@class, 'cart-item') and contains(., '${item_name}')]//button[contains(text(), 'Remove')]
    Wait Until Element Is Visible    ${remove_button}
    Click Element    ${remove_button}

Verify Cart Is Empty
    Wait Until Element Is Visible    ${EMPTY_CART_MESSAGE}

Proceed To Checkout
    Wait Until Element Is Visible    ${CHECKOUT_BUTTON}
    Click Element    ${CHECKOUT_BUTTON}
    Wait Until Page Contains Element    //body

Fill Delivery Information
    [Arguments]    ${address}    ${phone}
    Wait Until Element Is Visible    ${DELIVERY_ADDRESS}
    Input Text    ${DELIVERY_ADDRESS}    ${address}
    Wait Until Element Is Visible    ${PHONE_INPUT}
    Input Text    ${PHONE_INPUT}    ${phone}

Add Delivery Notes
    [Arguments]    ${notes}
    Wait Until Element Is Visible    ${DELIVERY_NOTES}
    Input Text    ${DELIVERY_NOTES}    ${notes}

Select Payment Method
    [Arguments]    ${method}
    ${payment_radio}    Set Variable    //input[@name='payment_method' and @value='${method}']
    Wait Until Element Is Visible    ${payment_radio}
    Click Element    ${payment_radio}

Fill Payment Details
    [Arguments]    ${card_number}    ${expiry_month}    ${expiry_year}    ${cvv}    ${cardholder_name}
    Wait Until Element Is Visible    ${CARD_NUMBER}
    Input Text    ${CARD_NUMBER}    ${card_number}
    Select From List By Value    ${EXPIRY_MONTH}    ${expiry_month}
    Select From List By Value    ${EXPIRY_YEAR}    ${expiry_year}
    Wait Until Element Is Visible    ${CVV}
    Input Text    ${CVV}    ${cvv}
    Wait Until Element Is Visible    ${CARDHOLDER_NAME}
    Input Text    ${CARDHOLDER_NAME}    ${cardholder_name}

Place Order
    Wait Until Element Is Visible    ${PLACE_ORDER_BUTTON}
    Click Element    ${PLACE_ORDER_BUTTON}
    Wait Until Page Contains Element    //body

Verify Order Confirmation
    Wait Until Element Is Visible    ${ORDER_NUMBER}
    Wait Until Element Is Visible    ${ORDER_STATUS}
    Wait Until Element Is Visible    ${ORDER_TOTAL}

Verify Order Contains Notes
    [Arguments]    ${notes}
    Wait Until Page Contains    ${notes}

Wait For Error Message
    [Arguments]    ${message}
    Wait Until Page Contains    ${message}
    Page Should Contain    ${message}
