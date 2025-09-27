*** Settings ***
Documentation    This is a course project.
Library    SeleniumLibrary
#run the script: robot -d results tests/crm.robot

*** Variables ***


*** Test Cases ***
Should be able to add new customer
    [Documentation]                This is how you document within tests
    [Tags]                         1006    Smoke    Contacts
    Log                            Starting the test case (providing info in the log)
    Open Browser                   https://automationplayground.com/crm/    chrome
    Wait Until Page Contains       Customers Are Priority One
    #Login
    Click Link                     id=SignIn
    Wait Until Page Contains       Login
    Input Text                     id=email-id     admin@robotframeworktutorial.com
    Input Text                     id=password     qwe
    Click Button                   id=submit-id
    Wait Until Page Contains       Our Happy Customers
    #Add new Customer
    Click Link                     id=new-customer
    Wait Until Page Contains       Add Customer
    #Fill in form
    Input Text                     id=EmailAddress    janedoe@mail.com
    Input Text                     id=FirstName    Jane
    Input Text                     id=LastName    Doe
    Input Text                     id=City    Dallas
    Select From List By Value      id=StateOrRegion    TX
    Select Radio Button            gender    female
    Select Checkbox                name=promos-name
    Click Button                   Submit
    Wait Until Page Contains       Success! New customer added.

    Sleep                          3s
    Close Browser


*** Keywords ***

