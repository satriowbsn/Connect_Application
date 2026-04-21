*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${browser}    chrome
${url}        https://stage-connect.beed.world/

*** Test Cases ***
Filter Forum To My Post
    LoginToApplication
    NavigateToForum
    FilterToMyPost
    VerifyMyPostFilterApplied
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
    Wait Until Element Is Visible    xpath=//button[contains(@class, 'nav-item')]//img[contains(@src, 'button-forum.svg')]    timeout=10s
    Click Element    xpath=//button[contains(@class, 'nav-item')]//img[contains(@src, 'button-forum.svg')]
    sleep    2s

FilterToMyPost
    
    Wait Until Element Is Visible    xpath=//label[contains(text(), 'All Forum')]    timeout=10s
    Click Element    xpath=//label[contains(text(), 'All Forum')]
    sleep    1s
    
    
    Wait Until Element Is Visible    xpath=//div[contains(text(), 'My Post')]    timeout=5s
    Click Element    xpath=//div[contains(text(), 'My Post')]
    sleep    2s

VerifyMyPostFilterApplied
    
    Wait Until Page Contains    My Post    timeout=5s
    Log    Successfully filtered to My Post