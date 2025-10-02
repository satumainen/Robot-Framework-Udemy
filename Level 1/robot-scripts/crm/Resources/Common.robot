*** Settings ***
Library             SeleniumLibrary

*** Variables ***
${BROWSER}    chrome

*** Keywords ***
Begin Web Test
    Open Browser    browser=${BROWSER}
    #Maximising browser window gives a more consistent experience with locators
    Maximize Browser Window

End Web Test
    Close Browser

