*** Settings ***
Library            SeleniumLibrary

*** Variables ***
${SIGNEDOUT_HEADER}        Signed Out

*** Keywords ***
Verify Page Loaded
    Wait Until Page Contains    ${SIGNEDOUT_HEADER}