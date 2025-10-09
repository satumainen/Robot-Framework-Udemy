*** Settings ***
Resource    ./PO/BackOfficeHome.robot
Resource    ./PO/BackOfficeTopNav.robot

*** Variables ***


*** Keywords ***
Go to landing page
    BackOfficeHome.Navigate To
    #BackOfficeHome.Verify Page Loaded
