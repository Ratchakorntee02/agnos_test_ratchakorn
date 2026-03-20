#use SeleniumLibrary for automate test
#automate test login pass & fail 
#dowload, tab and log out

*** Settings ***
Documentation     A resource file with reusable keywords and variables.
...
...               The system specific keywords created here form our own
...               domain specific language. They utilize keywords provided
...               by the imported SeleniumLibrary.
Library           SeleniumLibrary


#test login email password pass
*** Variables ***
${SERVER}         dev.app.agnoshealth.com
${BROWSER}        Chrome
${DELAY}          1
${VALID USER}     test@gmail.com
${VALID PASSWORD}    12345
${LOGIN URL}      https://${SERVER}/ai_dashboard/login
${WELCOME URL}    https://${SERVER}/ai_dashboard
${ERROR URL}      https://${SERVER}/ai_dashboard/login


#Open browser for test 
*** Keywords ***
Open Browser To Login Page
    Open Browser    ${LOGIN URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    ${DELAY}
    Login Page Should Be Open

#Title
Login Page Should Be Open
    Title Should Be    Agnos

#Login
Go To Login Page
    Go To    ${LOGIN URL}
    Login Page Should Be Open

#Input email
Input Username
    [Arguments]    ${username}
    Input Text    Email    ${username}

#Input password
Input Password
    [Arguments]    ${password}
    Input Text    password    ${password}

#Login to web
Submit Credentials
    Click Button    Sign in

#go to use webpage
Welcome Page Should Be Open
    Location Should Be    ${WELCOME URL}
    Title Should Be    Agnos

#dowload file
Click Download
    Click Button    Download
    Click Button    ยืนยัน

#choose tab All, In progress and Complete
Click Tab
    [Arguments]    ${tab_name}
    Click Element    xpath=//*[text()="${tab_name}"]

#Log out from web
Click Log out
    Click Button    Log Out