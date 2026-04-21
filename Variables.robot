*** Settings ***
Resource                                   ../config.robot

*** Variables ***
${ImageDirectory}                          ${ROOT}/Files/Images
${UserNameField}                           xpath=//*[@id="Username"]
${PasswordField}                           xpath=//*[@id="Password"]
${LoginButton}                             xpath=/html/body/section/div/div/div[2]/div/div/div/div/div[2]/div/div/div/form/fieldset/div[3]/button
${ConnectCreateButton}                     xpath=/html/body/app-root/app-layout/app-sidebar/app-top-nav/shared-top-nav/header/div[2]/div[2]/div[1]/img
${CreateAnnouncementButton}                xpath=/html/body/app-root/app-layout/app-sidebar/app-top-nav/shared-top-nav/header/div[2]/div[2]/div[2]/button[1]
${CreateAnnouncementTitleField}            xpath=//*[@id="mat-mdc-dialog-0"]/div/div/app-announcement-form/form/mat-dialog-content/div[1]/div/input
${CreateaAnnouncementCoverImageInput}      xpath=//*[@id="mat-mdc-dialog-0"]/div/div/app-announcement-form/form/mat-dialog-content/div[2]/input[2]
${CreateAnnouncementDescriptionField}      xpath=//*[@id="mat-mdc-dialog-0"]/div/div/app-announcement-form/form/mat-dialog-content/textarea
${CreateAnnouncementStartDateField}        xpath=//*[@id="mat-mdc-dialog-0"]/div/div/app-announcement-form/form/mat-dialog-content/div[3]/div/div[1]/input
${CreateAnnouncementEndDateField}          xpath=//*[@id="mat-mdc-dialog-0"]/div/div/app-announcement-form/form/mat-dialog-content/div[3]/div/div[2]/input
${CreateAnnouncementAttachmentsInput}      xpath=//*[@id="mat-mdc-dialog-0"]/div/div/app-announcement-form/form/mat-dialog-content/div[4]/input[2]
${CreateAnnouncementAttachmentsInput2}     xpath=//*[@id="mat-mdc-dialog-0"]/div/div/app-announcement-form/form/mat-dialog-content/div[5]/input[2]
${CreateAnnouncementTagField}              xpath=//*[@id="mat-mdc-chip-list-input-0"]
${CreateAnnouncementInviteButton}          xpath=//*[@id="mat-mdc-dialog-0"]/div/div/app-announcement-form/form/mat-dialog-actions/button[2]
${CreateAnnoucementInviteSearch}           xpath=//*[@id="mat-mdc-dialog-1"]/div/div/app-invite-user/form/mat-dialog-content/div[2]/app-individual-tab/div/div/div[2]/beed-custom-input-search/div/div/div[2]/input
${InvitePopupFirstUserName}                xpath=//*[@id="cdk-drop-list-0"]//*/div[2]/h3
${InvitePopupAddedUsersArea}               xpath=//*[@id="cdk-drop-list-1"]
${InvitePopupAddedUsersArea2}              xpath=//*[@id="cdk-drop-list-1"]/div
${InvitePopupFirstUser}                    xpath=//*[@id="cdk-drop-list-0"]/div/div
