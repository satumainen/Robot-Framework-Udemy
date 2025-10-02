*** Settings ***
Library            SeleniumLibrary

*** Variables ***
${CUSTOMERS_HEADER_LABEL}          Our Happy Customers
${CUSTOMERS_ADD_CUSTOMER_LINK}     id=new-customer
${CUSTOMERS_ADD_SUCCESS_LABEL}     Success! New customer added.


*** Keywords ***
Verify Page Loaded
    Wait Until Page Contains       ${CUSTOMERS_HEADER_LABEL}

Click "New Customer" Link
    Click Link                     ${CUSTOMERS_ADD_CUSTOMER_LINK}

Verify New Customer Was Added
    Wait Until Page Contains       ${CUSTOMERS_ADD_SUCCESS_LABEL}
    

