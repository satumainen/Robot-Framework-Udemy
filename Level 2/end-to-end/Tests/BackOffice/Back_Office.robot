*** Settings ***
Documentation    This test suite is an exercise in Robot Framework.
Resource          ../../Data/InputData.robot
Resource          ../../Resources/BackOffice/BackOfficeApp.robot
Resource          ../../Resources/Common/CommonWeb.robot
Test Setup        Begin Web Test
Test Teardown     End Web Test


#run the script: robot -d results tests/BackOffice/Back_Office.robot

*** Test Cases ***
User Should Be Able To Access "Landing Page"
    [Documentation]    This is test 1
    [Tags]             BO1
    BackOfficeApp.Go to landing page
