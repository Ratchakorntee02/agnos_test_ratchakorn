*** Settings ***
Documentation     A test suite with a single test for valid login.
...
...               This test has a workflow that is created using keywords in
...               the imported resource file.
Resource          login.robot

*** Test Cases ***
Valid Login
    Open Browser To Login Page
    Input Username    test@gmail.com
    Input Password    12345
    Submit Credentials
    Welcome Page Should Be Open

    Click Download

    Click Tab    Open
    Click Tab    In progress
    Click Tab    Completed
    Click Tab    Open
    
    Click Log out
    [Teardown]    Close Browser