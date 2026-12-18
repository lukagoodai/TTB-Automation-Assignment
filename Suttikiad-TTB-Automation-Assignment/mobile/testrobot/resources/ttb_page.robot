*** Settings ***
Library    AppiumLibrary

*** Variables ***
${REMOTE_URL}           http://localhost:4723/wd/hub
${PLATFORM_NAME}        Android
${DEVICE_NAME}          emulator-5554
${APP_PATH}             ${CURDIR}/app-release.apk
# ค่าด้านล่างอ่านมาจาก APK จริง (AndroidManifest)
${APP_PACKAGE}          com.avjindersinghsekhon.minimaltodo
${APP_ACTIVITY}         com.example.avjindersinghsekhon.toodle.MainActivity

# --- Locators (id ต้องขึ้นต้นด้วย id= ) ---
${BTN_ADD_MAIN}         id=${APP_PACKAGE}:id/addToDoItemFAB
${TXT_TITLE_INPUT}      id=${APP_PACKAGE}:id/userToDoEditText
${SWITCH_REMIND}        id=${APP_PACKAGE}:id/toDoHasDateSwitchCompat
${TXT_REMIND_DATE}      id=${APP_PACKAGE}:id/newTodoDateEditText
${BTN_SAVE_TASK}        id=${APP_PACKAGE}:id/makeToDoFloatingActionButton
${LBL_TASK_NAME}        id=${APP_PACKAGE}:id/toDoListItemTextview
${LBL_EMPTY_LIST}       id=${APP_PACKAGE}:id/toDoEmptyView

${BTN_MORE_OPTIONS}     accessibility_id=More options
${MENU_SETTINGS}        xpath=//*[@text='Settings']
${MENU_ABOUT}           xpath=//*[@text='About']
${CHK_NIGHT_MODE}       xpath=//*[@text='Night Mode']
${BTN_UNDO}             xpath=//*[@text='UNDO']

*** Keywords ***
Open Todo Application
    Open Application    ${REMOTE_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    automationName=UiAutomator2
    ...    app=${APP_PATH}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    appWaitActivity=*
    ...    autoGrantPermissions=true
    ...    newCommandTimeout=120

Input Task Title
    [Arguments]    ${title}
    Wait Until Element Is Visible    ${TXT_TITLE_INPUT}    10s
    Clear Text    ${TXT_TITLE_INPUT}
    Input Text    ${TXT_TITLE_INPUT}    ${title}

Save Task
    Click Element    ${BTN_SAVE_TASK}

Add New Task
    [Arguments]    ${title}
    Wait Until Element Is Visible    ${BTN_ADD_MAIN}    15s
    Click Element    ${BTN_ADD_MAIN}
    Input Task Title    ${title}
    Save Task

Verify Task Is Created
    [Arguments]    ${expected_title}
    Wait Until Element Is Visible    ${LBL_TASK_NAME}    10s
    Element Text Should Be    ${LBL_TASK_NAME}    ${expected_title}

Swipe Task To Delete
    [Documentation]    ปัดรายการจากขวาไปซ้าย โดยใช้ตำแหน่งจริงของรายการ
    Wait Until Element Is Visible    ${LBL_TASK_NAME}    10s
    ${loc}=        Get Element Location    ${LBL_TASK_NAME}
    ${width}=      Get Window Width
    ${y}=          Evaluate    int($loc['y']) + 10
    ${start_x}=    Evaluate    int(int($width) * 0.9)
    ${end_x}=      Evaluate    int(int($width) * 0.1)
    Swipe    start_x=${start_x}    start_y=${y}    end_x=${end_x}    end_y=${y}    duration=500ms

Open More Options
    Wait Until Element Is Visible    ${BTN_MORE_OPTIONS}    10s
    Click Element    ${BTN_MORE_OPTIONS}
