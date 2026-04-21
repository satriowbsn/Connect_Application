*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${browser}    chrome
${url}        https://stage-connect.beed.world/
${updated_title}    Updated Test Private Post
${updated_content}    This post has been updated by automation

*** Test Cases ***
Edit Existing Post
    LoginToApplication
    NavigateToForum
    OpenPostToEdit
    EditPost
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
    Click Element    xpath=//button[contains(@class, 'nav-item')]//img[contains(@src, 'button-forum.svg')]
    sleep    2s

OpenPostToEdit
    Wait Until Element Is Visible    xpath=//h3[contains(text(), 'Test Private Post')]    timeout=10s
    Click Element    xpath=//h3[contains(text(), 'Test Private Post')]
    sleep    2s
    
    Wait Until Element Is Visible    xpath=//img[@alt='edit']    timeout=10s
    Click Element    xpath=//img[@alt='edit']
    sleep    2s

EditPost
    Wait Until Element Is Visible    xpath=//button[.//span[contains(text(), 'Update post')]]    timeout=10s
    
    Click Element    xpath=//input[@placeholder='Enter post title']
    Press Keys    None    CTRL+a
    Input Text    xpath=//input[@placeholder='Enter post title']    ${updated_title}
    
    Click Element    xpath=//textarea[@placeholder='Enter post content']
    Press Keys    None    CTRL+a
    Input Text    xpath=//textarea[@placeholder='Enter post content']    ${updated_content}
    
    Click Element    xpath=//button[.//span[contains(text(), 'Update post')]]
    sleep    3s