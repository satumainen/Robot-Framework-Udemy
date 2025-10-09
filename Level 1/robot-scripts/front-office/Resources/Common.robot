*** Settings ***
Library    SeleniumLibrary

*** Variables ***


*** Keywords ***
Begin Web Test
    Open Browser    browser=${BROWSER}
    Maximize Browser Window

End Web Test
    Close All Browsers

