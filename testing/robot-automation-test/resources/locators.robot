*** Settings ***
Documentation    Page locators for TastyIgniter Robot Framework tests

*** Variables ***
# Registration Page Locators
${REGISTER_FIRST_NAME_INPUT}        //input[@id='first-name']
${REGISTER_LAST_NAME_INPUT}         //input[@id='last-name']
${REGISTER_EMAIL_INPUT}             //input[@id='email']
${REGISTER_PASSWORD_INPUT}          //input[@id='password']
${REGISTER_CONFIRM_PASSWORD_INPUT}  //input[@id='password-confirm']
${REGISTER_PHONE_INPUT}             //input[@id='telephone']
${REGISTER_BUTTON}                  //button[@type='submit']
${REGISTER_TERMS_CHECKBOX}          //input[@id='terms']
${REGISTER_ERROR_MESSAGE}           //div[contains(@class, 'error') or contains(@class, 'alert') or contains(@class, 'danger')]
${REGISTER_SUCCESS_MESSAGE}         //div[contains(@class, 'success') or contains(@class, 'alert-success')]

# Login Page Locators
${LOGIN_EMAIL_INPUT}               //input[@name='email' or @id='email' or @type='email']
${LOGIN_PASSWORD_INPUT}            //input[@name='password' or @id='password' or @type='password']
${LOGIN_BUTTON}                    //button[@type='submit' or contains(text(), 'Login') or contains(text(), 'Sign In')]
${LOGIN_REMEMBER_ME_CHECKBOX}      //input[@name='remember' or @id='remember']
${LOGIN_FORGOT_PASSWORD_LINK}      //a[contains(text(), 'Forgot') or contains(text(), 'Reset')]
${LOGIN_ERROR_MESSAGE}             //div[contains(@class, 'error') or contains(@class, 'alert') or contains(@class, 'danger')]
${LOGIN_SUCCESS_MESSAGE}           //div[contains(@class, 'success') or contains(@class, 'alert-success')]

# Home Page Locators
${HOME_LOGO}                       //img[contains(@alt, 'logo') or contains(@class, 'logo')]
${HOME_NAVIGATION_MENU}            //nav or //ul[contains(@class, 'nav')]
${HOME_SEARCH_BOX}                 //input[@type='search' or @placeholder*='search' or @name='search']
${HOME_CART_ICON}                  //a[contains(@href, 'cart') or contains(@class, 'cart')]
${HOME_USER_MENU}                  //div[contains(@class, 'user') or contains(@class, 'profile')]
${HOME_LOGOUT_LINK}                //a[contains(text(), 'Logout') or contains(text(), 'Sign Out')]

# Menu Page Locators
${MENU_ITEMS}                      //div[contains(@class, 'menu-item') or contains(@class, 'food-item')]
${ADD_TO_CART_BUTTON}              //button[contains(text(), 'Add to Cart') or contains(@class, 'add-cart')]
${ITEM_NAME}                       //h3 or //h4 or //span[contains(@class, 'name')]
${ITEM_PRICE}                      //span[contains(@class, 'price') or contains(@class, 'cost')]
${ITEM_DESCRIPTION}                //p[contains(@class, 'description')]
${CATEGORY_FILTER}                 //select[@name='category'] or //div[contains(@class, 'category')]
${SEARCH_INPUT}                    //input[@type='search' or @placeholder*='search']

# Cart Page Locators
${CART_ITEMS}                      //div[contains(@class, 'cart-item') or contains(@class, 'item')]
${QUANTITY_INPUT}                  //input[@type='number' or @name='quantity']
${REMOVE_BUTTON}                   //button[contains(text(), 'Remove') or contains(@class, 'remove')]
${UPDATE_BUTTON}                   //button[contains(text(), 'Update') or contains(@class, 'update')]
${SUBTOTAL}                        //span[contains(@class, 'subtotal') or contains(text(), 'Subtotal')]
${TAX}                             //span[contains(@class, 'tax') or contains(text(), 'Tax')]
${TOTAL}                           //span[contains(@class, 'total') or contains(text(), 'Total')]
${CHECKOUT_BUTTON}                 //button[contains(text(), 'Checkout') or contains(@class, 'checkout')]
${EMPTY_CART_MESSAGE}              //div[contains(text(), 'empty') or contains(text(), 'no items')]

# Checkout Page Locators
${DELIVERY_ADDRESS}                //textarea[@name='address' or @id='address']
${PHONE_INPUT}                     //input[@name='phone' or @id='phone']
${DELIVERY_NOTES}                  //textarea[@name='notes' or @id='notes']
${PAYMENT_METHOD}                  //input[@name='payment_method']
${CARD_NUMBER}                     //input[@name='card_number' or @id='card_number']
${EXPIRY_MONTH}                    //select[@name='expiry_month']
${EXPIRY_YEAR}                     //select[@name='expiry_year']
${CVV}                             //input[@name='cvv' or @id='cvv']
${CARDHOLDER_NAME}                 //input[@name='cardholder_name']
${PLACE_ORDER_BUTTON}              //button[contains(text(), 'Place Order') or contains(text(), 'Complete Order')]
${ORDER_SUMMARY}                   //div[contains(@class, 'order-summary')]
${DELIVERY_TIME}                   //select[@name='delivery_time']

# Order Confirmation Page Locators
${ORDER_NUMBER}                    //span[contains(@class, 'order-number') or contains(text(), 'Order #')]
${ORDER_STATUS}                    //span[contains(@class, 'status')]
${ESTIMATED_DELIVERY}              //span[contains(@class, 'delivery-time')]
${ORDER_TOTAL}                     //span[contains(@class, 'total')]
${TRACK_ORDER_BUTTON}              //button[contains(text(), 'Track Order')]
${PRINT_RECEIPT_BUTTON}            //button[contains(text(), 'Print')]

# Admin Page Locators
${ADMIN_LOGIN_FORM}                //form[contains(@action, 'login')]
${ADMIN_DASHBOARD}                 //div[contains(@class, 'dashboard')]
${ADMIN_ORDERS_MENU}               //a[contains(text(), 'Orders') or contains(@href, 'orders')]
${ADMIN_MENU_MANAGEMENT}           //a[contains(text(), 'Menu') or contains(@href, 'menu')]
${ADMIN_CUSTOMERS_MENU}            //a[contains(text(), 'Customers') or contains(@href, 'customers')]
${ADMIN_SETTINGS_MENU}             //a[contains(text(), 'Settings') or contains(@href, 'settings')]
${ADMIN_NEW_ORDER_NOTIFICATION}   //div[contains(@class, 'notification')]

# Common Locators
${LOADING_SPINNER}                 //div[contains(@class, 'loading') or contains(@class, 'spinner')]
${SUCCESS_ALERT}                   //div[contains(@class, 'alert-success') or contains(@class, 'success')]
${ERROR_ALERT}                     //div[contains(@class, 'alert-danger') or contains(@class, 'error')]
${WARNING_ALERT}                   //div[contains(@class, 'alert-warning') or contains(@class, 'warning')]
${INFO_ALERT}                      //div[contains(@class, 'alert-info') or contains(@class, 'info')]
${MODAL_DIALOG}                    //div[contains(@class, 'modal')]
${MODAL_CLOSE_BUTTON}              //button[contains(@class, 'close') or contains(text(), '×')]
${CONFIRM_BUTTON}                 //button[contains(text(), 'Confirm') or contains(text(), 'Yes')]
${CANCEL_BUTTON}                   //button[contains(text(), 'Cancel') or contains(text(), 'No')]
