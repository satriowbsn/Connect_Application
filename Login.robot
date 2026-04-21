*** Settings ***
Library    SeleniumLibrary
Resource   ../Resources/Variables.robot

*** Keywords ***
Login
    [Arguments]    ${userName}    ${password}

    Wait Until Element Is Visible    ${UserNameField}    10s
    Input Text    ${UserNameField}    ${userName}
    Input Text    ${PasswordField}    ${password}
    Click Button  ${LoginButton}