*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${browser}    chrome
${url}        https://stage-connect.beed.world/

*** Test Cases ***
Navigate To Forum Page
    LoginToApplication
    NavigateToForum
    VerifyForumPageLoaded
    sleep    3s
    Close Browser

*** Keywords ***
LoginToApplication
    Open Browser    ${url}    ${browser}
    Maximize Browser Window
    sleep    2s
    Click Element    xpath=//*[@id="Username"]
    Input Text    xpath=//*[@id="Username"]    teacher2@dispostable.com
    Click Element    xpath=//*[@id="Password"]
    Input Text    xpath=//*[@id="Password"]    1qaz@WSX
    Click Button    xpath=//*[contains(text(), 'Login')]
    sleep    3s

NavigateToForum
    
    Wait Until Element Is Visible    xpath=//img[@alt='Icon' and @src='assets/svg/button-forum.svg']    timeout=10s
    Click Element    xpath=//img[@alt='Icon' and @src='assets/svg/button-forum.svg']
    sleep    2s

VerifyForumPageLoaded
    
    Wait Until Page Contains    Forum    timeout=5s
    Page Should Contain Element    xpath=//button[contains(text(), 'All Forum')]
    Log    Successfully navigated to Forum page