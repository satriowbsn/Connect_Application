*** Settings ***
Resource    ../../Resources/Variables.robot
Resource    ../../Resources/Login.robot

*** Variables ***
${URL}           https://stage-connect.beed.world/
${BROWSER}       chrome
${Today}         Get Curret Date    result_format=%d/%m/%y
${FutureDate}    Get Current Date    increment=+2 days    result_format=%d/%m/%y

*** Test Cases ***
Create Announcement
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Login    teacher1@dispostable.com    1qaz@WSX
    Wait Until Element Is Visible    ${ConnectCreateButton}    10s
    
    Click Element    ${ConnectCreateButton}
    Click Button    ${CreateAnnouncementButton}
    Wait Until Element Is Visible    ${CreateAnnouncementTitleField}
    Input Text    ${CreateAnnouncementTitleField}    New Automation Announcement
    Choose File    ${CreateaAnnouncementCoverImageInput}    ${ImageDirectory}/Image01.png
    Input Text    ${CreateAnnouncementDescriptionField}    Announcement Description for announcement created using automation
    Click Element    ${CreateAnnouncementStartDateField}
    Sleep    1s
    Click Element    ${CreateAnnouncementEndDateField}
    Sleep    1s
    Choose File    ${CreateAnnouncementAttachmentsInput}    ${ImageDirectory}/Image02.png
    Choose File    ${CreateAnnouncementAttachmentsInput2}    ${ImageDirectory}/Image03.png
    Input Text    ${CreateAnnouncementTagField}    Automation
    Press Keys    ${CreateAnnouncementTagField}    ENTER
    Click Button    ${CreateAnnouncementInviteButton}
    Wait Until Element Is Visible    ${InvitePopupFirstUserName}
    Input Text    ${CreateAnnoucementInviteSearch}    noel
    sleep    2s
    Wait Until Element Is Visible    ${InvitePopupFirstUserName}
    Click Element    ${InvitePopupFirstUser}
    Drag And Drop   ${InvitePopupFirstUser}    ${InvitePopupAddedUsersArea2}

    Sleep    10s
    Close Browser