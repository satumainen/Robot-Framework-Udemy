*** Settings ***
Library                SeleniumLibrary

*** Variables ***
${ADD_CUSTOMER_LABEL}      Add Customer

#Locators
${ADDCUSTOMER_EMAIL_FIELD}              EmailAddress
${ADDCUSTOMER_FIRSTNAME_FIELD}          FirstName
${ADDCUSTOMER_LASTNAME_FIELD}           LastName
${ADDCUSTOMER_CITY_FIELD}               City
${ADDCUSTOMER_STATEREGION_DROPDOWN}     StateOrRegion
${ADDCUSTOMER_GENDER_RADIOBUTTON}       gender
${ADDCUSTOMER_PROMO_CHECKBOX}           promos-name
${ADDCUSTOMER_SUBMIT_BUTTON}            Submit


*** Keywords ***
Verify Page Loaded
    Wait Until Page Contains       ${ADD_CUSTOMER_LABEL}

Add New Customer
    [Arguments]    ${CUSTOMER_EMAIL}    ${CUSTOMER_FIRST_NAME}    ${CUSTOMER_LAST_NAME}    ${CUSTOMER_CITY}    ${CUSTOMER_GENDER}    ${CUSTOMER_STATE}
    Fill "Customer Form" Fields    ${CUSTOMER_EMAIL}    ${CUSTOMER_FIRST_NAME}    ${CUSTOMER_LAST_NAME}    ${CUSTOMER_CITY}    ${CUSTOMER_GENDER}    ${CUSTOMER_STATE}
    Click "Submit" Button

Fill "Customer Form" Fields
    [Arguments]    ${CUSTOMER_EMAIL}    ${CUSTOMER_FIRST_NAME}    ${CUSTOMER_LAST_NAME}    ${CUSTOMER_CITY}    ${CUSTOMER_GENDER}    ${CUSTOMER_STATE}
    Input Text                     id=${ADDCUSTOMER_EMAIL_FIELD}    ${CUSTOMER_EMAIL}
    Input Text                     id=${ADDCUSTOMER_FIRSTNAME_FIELD}    ${CUSTOMER_FIRST_NAME}
    Input Text                     id=${ADDCUSTOMER_LASTNAME_FIELD}    ${CUSTOMER_LAST_NAME}
    Input Text                     id=${ADDCUSTOMER_CITY_FIELD}    ${CUSTOMER_CITY}
    Select From List By Value      id=${ADDCUSTOMER_STATEREGION_DROPDOWN}    ${CUSTOMER_STATE}
    Select Radio Button            ${ADDCUSTOMER_GENDER_RADIOBUTTON}    ${CUSTOMER_GENDER}
    Select Checkbox                name=${ADDCUSTOMER_PROMO_CHECKBOX}

Click "Submit" Button
    Click Button                   ${ADD_CUSTOMER_SUBMIT_BUTTON}
