*** Settings ***
Documentation    This is a course project.
Library    SeleniumLibrary
#run the script: robot -d results tests/crm.robot

*** Variables ***


*** Test Cases ***
Should be able to add new customer
    [Documentation]    This is how you document within tests
    [Tags]             1006    Smoke    Contacts
    # This is a comment
    Log                Starting the test case (providing info in the log)
    Open Browser       https://automationplayground.com/crm/    chrome
    Sleep              3s
    Close Browser


*** Keywords ***

