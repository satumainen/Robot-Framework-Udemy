*** Settings ***
Resource    ./PO/FrontOfficeHome.robot
Resource    ./PO/FrontOfficeTeam.robot
Resource    ./PO/FrontOfficeTopNav.robot

*** Variables ***
${TEAM_LABEL}                Our Amazing Team

*** Keywords ***
Go to landing page
    FrontOfficeHome.Navigate To
    FrontOfficeHome.Verify Page Loaded


Go to "Team" Page
    FrontOfficeTopNav.Select "Team" Page


Validate "Team" Page
    Page Should Contain        ${TEAM_LABEL}