*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${TEAM_HEADER_SELECTOR}          css=#team > div > div:nth-child(1) > div > h2
${TEAM_HEADER_TEXT}              Our Amazing Team

*** Keywords ***
Verify Page Loaded
    Wait Until Page Contains      ${TEAM_HEADER_SELECTOR}

Validate Page Contains
    ${ELEMENT_TEXT}               Get Text    ${TEAM_HEADER_SELECTOR}
    Should Be Equal As Strings    ${ELEMENT_TEXT}    Our Amazing Team    ignore_case=true
    Element Text Should Be        ${TEAM_HEADER_SELECTOR}    ${TEAM_HEADER_TEXT}