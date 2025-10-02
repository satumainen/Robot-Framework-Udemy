*** Settings ***
Library            SeleniumLibrary

*** Variables ***
${SIGNIN_EMAIL_TEXFIELD}      email-id
${SIGNIN_PASSWORD_TEXTFIELD}   password
${SIGNIN_SUBMIT_BUTTON}     submit-id


*** Keywords ***
Verify Page Loaded
    Wait Until Page Contains       Login

Login With Valid Credentials
    [Arguments]                    ${EMAIL}    ${PASSWORD}
    Fill Email Field               ${EMAIL}
    Fill Password Field            ${PASSWORD}
    Click "Submit" Button

Fill Email Field
    [Arguments]                    ${EMAIL}
    Input Text                     id=${SIGNIN_EMAIL_TEXFIELD}  ${EMAIL}

Fill Password Field
    [Arguments]                    ${PASSWORD}
    Input Text                     id=${SIGNIN_PASSWORD_TEXTFIELD}    ${PASSWORD}

Click "Submit" Button
    Click Button                   id=${SIGNIN_SUBMIT_BUTTON}

