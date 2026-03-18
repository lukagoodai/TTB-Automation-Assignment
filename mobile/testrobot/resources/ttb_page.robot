*** Settings ***
Library           AppiumLibrary

*** Variables ***
${REMOTE_URL}           http://localhost:4723/wd/hub
${PLATFORM_NAME}        Android
${DEVICE_NAME}          emulator-5554
${APP_PACKAGE}          com.avjinder.minimaltodo
${APP_ACTIVITY}         .MainActivity


${BTN_ADD_MAIN}         id:com.avjinder.minimaltodo:id/addToDoItemFAB
${TXT_TITLE_INPUT}      id:com.avjinder.minimaltodo:id/userToDoEditText
${SWITCH_REMIND}        id:com.avjinder.minimaltodo:id/toDoHasReminderSwitch
${BTN_SAVE_TASK}        id:com.avjinder.minimaltodo:id/makeToDoFloatingActionButton
${LBL_TASK_NAME}        id:com.avjinder.minimaltodo:id/toDoListItemTextview

${BTN_MORE_OPTIONS}     xpath=//android.widget.ImageView[@content-desc="More options"]
${BTN_SETTINGS}         xpath=//*[@text='Settings']
${BTN_THEME}            xpath=//*[@text='Theme']

*** Keywords ***
Open Todo Application
    Open Application    ${REMOTE_URL}    
    ...    platformName=${PLATFORM_NAME}    
    ...    deviceName=${DEVICE_NAME}    
    ...    appPackage=${APP_PACKAGE}    
    ...    appActivity=${APP_ACTIVITY}    
    ...    automationName=UiAutomator2

Input Task Title
    [Arguments]    ${title}
    Wait Until Element Is Visible    ${TXT_TITLE_INPUT}    10s
    Input Text    ${TXT_TITLE_INPUT}    ${title}

Save Task
    Click Element    ${BTN_SAVE_TASK}

Verify Task Is Created
    [Arguments]    ${expected_title}
    Wait Until Element Is Visible    ${LBL_TASK_NAME}    10s
    Element Text Should Be    ${LBL_TASK_NAME}    ${expected_title}

Swipe To Delete Task
    [Documentation]    ปัดจากขวาไปซ้ายเพื่อลบรายการ
    Wait Until Element Is Visible    ${LBL_TASK_NAME}
    Swipe By Percent    90    20    10    20    1000

Change App Theme
    Wait Until Element Is Visible    ${BTN_MORE_OPTIONS}
    Click Element    ${BTN_MORE_OPTIONS}
    Wait Until Element Is Visible    ${BTN_SETTINGS}
    Click Element    ${BTN_SETTINGS}
    Wait Until Element Is Visible    ${BTN_THEME}
    Click Element    ${BTN_THEME}
    Click Element    xpath=//android.widget.CheckedTextView[2]