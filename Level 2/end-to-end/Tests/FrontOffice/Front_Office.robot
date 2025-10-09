*** Settings ***
Documentation    This test suite is an exercise in Robot Framework.
Resource          ../../Data/InputData.robot
Resource          ../../Resources/FrontOffice/FrontOfficeApp.robot
Resource          ../../Resources/Common/CommonWeb.robot
Test Setup        Begin Web Test
Test Teardown     End Web Test


#run the script: robot -d results tests/FrontOffice/Front_Office.robot

*** Test Cases ***
User Should Be Able To Access "Team Section"
    [Documentation]    This is test 1
    [Tags]             FO1
    FrontOfficeApp.Go to landing page
    FrontOfficeApp.Go to "Team" Page

"Team Section" Should Match Requirements
    [Documentation]    This is test 2
    [Tags]             FO2
    FrontOfficeApp.Go to landing page
    FrontOfficeApp.Go to "Team" Page
    FrontOfficeApp.Validate "Team" Page
