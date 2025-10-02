*** Settings ***
Resource                           ../Resources/PO/AddCustomer.robot
Resource                           ../Resources/PO/Customers.robot
Resource                           ../Resources/PO/Home.robot
Resource                           ../Resources/PO/LoggedOut.robot
Resource                           ../Resources/PO/SignIn.robot
Resource                           ../Resources/PO/TopNav.robot

*** Keywords ***
Go To "Home" Page
    Home.Navigate To
    Home.Verify Page Loaded

Log In With Valid Credentials
    [Arguments]    ${EMAIL}    ${PASSWORD}
    TopNav.Click "Sign In" Link
    SignIn.Verify Page Loaded
    SignIn.Login With Valid Credentials    ${EMAIL}    ${PASSWORD}
    Customers.Verify Page Loaded

User Should Be Able To Add A New Customer
    [Arguments]    ${CUSTOMER_EMAIL}    ${CUSTOMER_FIRST_NAME}    ${CUSTOMER_LAST_NAME}    ${CUSTOMER_CITY}    ${CUSTOMER_GENDER}    ${CUSTOMER_STATE}
    Customers.Click "New Customer" Link
    AddCustomer.Verify Page Loaded
    AddCustomer.Add New Customer    ${CUSTOMER_EMAIL}    ${CUSTOMER_FIRST_NAME}    ${CUSTOMER_LAST_NAME}    ${CUSTOMER_CITY}    ${CUSTOMER_GENDER}    ${CUSTOMER_STATE}
    Customers.Verify New Customer Was Added

User Should Be Able To Log Out
    TopNav.Click "Log Out" Link
    LoggedOut.Verify Page Loaded
