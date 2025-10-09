*** Settings ***
Documentation    This test suite is an exercise in Robot Framework.
Resource          ../../Data/InputData.robot
Resource          ../../Resources/FrontOffice/FrontOfficeApp.robot
Resource          ../../Resources/BackOffice/BackOfficeApp.robot
Resource          ../../Resources/Common/CommonWeb.robot
Test Setup        Begin Web Test
Test Teardown     End Web Test


#run the script: robot -d results tests/EndToEnd/End_to_End.robot

*** Test Cases ***
Should be able to access both sites
    [Documentation]    This is test 1
    [Tags]             E2E1
    FrontOfficeApp.Go to landing page
    BackOfficeApp.Go to landing page
