*** Settings ***
Documentation    This test suite is an exercise in Robot Framework.
Resource          ../Resources/FrontOfficeApp.robot
Resource          ../Resources/Common.robot
Test Setup        Begin Web Test
Test Teardown     End Web Test


#run the script: robot -d results tests/FrontOffice.robot

*** Variables ***
${BROWSER}          chrome
${START_URL}        https://automationplayground.com/front-office/

*** Test Cases ***
User Should Be Able To Access "Team Section"
    [Documentation]    This is test 1
    [Tags]             1
    FrontOfficeApp.Go to landing page
    FrontOfficeApp.Go to "Team" Page

"Team Section" Should Match Requirements
    [Documentation]    This is test 2
    [Tags]             2
    FrontOfficeApp.Go to landing page
    FrontOfficeApp.Go to "Team" Page
    FrontOfficeApp.Validate "Team" Page
