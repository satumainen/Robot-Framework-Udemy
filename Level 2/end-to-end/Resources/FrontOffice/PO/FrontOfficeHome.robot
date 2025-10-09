*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${HOME_NAVIGATION_ELEMENT}               id=mainNav

*** Keywords ***
Navigate To
    Go To                          ${FRONT_OFFICE_URL}

Verify Page Loaded
    [Documentation]    Note to self: Use Wait Until Page Contains Element when working with id, css, xpath
    Wait Until Page Contains Element    ${HOME_NAVIGATION_ELEMENT}    timeout=10s