*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${browser}    chrome
${url}        https://stage-connect.beed.world/
${post_title}    Test Private Post
${post_content}    This is a test private post created by automation
${post_tags}    test, automation

*** Test Cases ***
Login And Create Private Post
    LoginToApplication
    CreatePrivatePost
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

CreatePrivatePost
    Wait Until Element Is Visible    xpath=//img[@alt='button-create']    timeout=10s
    Click Element    xpath=//img[@alt='button-create']
    sleep    3s
    
    Wait Until Element Is Visible    xpath=//img[@alt='private']    timeout=10s
    Click Element    xpath=//img[@alt='private']
    sleep    3s
    
    Wait Until Element Is Visible    xpath=//input[@placeholder='Enter post title']    timeout=10s
    Input Text    xpath=//input[@placeholder='Enter post title']    ${post_title}
    
    Input Text    xpath=//textarea[@placeholder='Enter post content']    ${post_content}
    
    Input Text    xpath=//input[contains(@placeholder, 'Type in your tags')]    ${post_tags}
    
    sleep    2s
    
    Click Element    xpath=//span[contains(text(), 'Publish now')]
    sleep    3s
    
    Wait Until Page Contains    ${post_title}    timeout=5s