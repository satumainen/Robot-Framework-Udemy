*** Settings ***
Resource    ./PO/Home.robot
Resource    ./PO/Team.robot
Resource    ./PO/TopNav.robot

*** Variables ***
${TEAM_LABEL}                Our Amazing Team

*** Keywords ***
Go to landing page
    Home.Navigate To
    Home.Verify Page Loaded


Go to "Team" Page
    TopNav.Select "Team" Page


Validate "Team" Page
    Page Should Contain        ${TEAM_LABEL}