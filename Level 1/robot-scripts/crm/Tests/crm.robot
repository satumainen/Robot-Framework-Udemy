*** Settings ***
Documentation        This is a course project.
Resource             ../Resources/Common.robot
Resource             ../Resources/CrmApp.robot
Test Setup           Begin Web Test
Test Teardown        End Web Test

#run the script: robot -d results tests/crm.robot

*** Variables ***
#Log In Info
${VALID_LOGIN_EMAIL}         admin@robotframeworktutorial.com
${VALID_LOGIN_PASSWORD}      MySuperStrongPassword

#Customer Information
${CUSTOMER_EMAIL}          janedoe@mail.com
${CUSTOMER_FIRST_NAME}     Jane
${CUSTOMER_LAST_NAME}      Doe
${CUSTOMER_CITY}           Dallas
${CUSTOMER_STATE}          TX
${CUSTOMER_GENDER}         female

*** Test Cases ***

Should be able to add new customer
    [Documentation]                This is how you document within tests
    [Tags]                         1
    CrmApp.Go To "Home" Page
    CrmApp.Log In With Valid Credentials    ${VALID_LOGIN_EMAIL}    ${VALID_LOGIN_PASSWORD}
    CrmApp.User Should Be Able To Add A New Customer     ${CUSTOMER_EMAIL}    ${CUSTOMER_FIRST_NAME}    ${CUSTOMER_LAST_NAME}    ${CUSTOMER_CITY}    ${CUSTOMER_GENDER}    ${CUSTOMER_STATE}
    CrmApp.User Should Be Able To Log Out


