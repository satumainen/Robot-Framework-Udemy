*** Settings ***
Library            SeleniumLibrary

*** Variables ***
${START_URL}                       https://automationplayground.com/crm/
${HOME_HEADER_LABEL}               Customers Are Priority One

*** Keywords ***
Navigate To
    Go To                          ${START_URL}

Verify Page Loaded
    Wait Until Page Contains       ${HOME_HEADER_LABEL}