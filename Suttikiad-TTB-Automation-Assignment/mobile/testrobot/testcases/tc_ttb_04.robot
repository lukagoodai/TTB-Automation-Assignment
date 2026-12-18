*** Settings ***
Resource          ../resources/import.robot
Test Setup        Open Todo Application
Test Teardown     Close Application

*** Test Cases ***
MOB-01 Create Task
    [Documentation]    สร้าง Task ใหม่ ต้องแสดงในหน้าหลัก
    Add New Task    Buy Milk
    Verify Task Is Created    Buy Milk

MOB-02 Create Task With Reminder
    [Documentation]    สร้าง Task พร้อมเปิด Remind Me ต้องบันทึกได้
    Wait Until Element Is Visible    ${BTN_ADD_MAIN}    15s
    Click Element    ${BTN_ADD_MAIN}
    Input Task Title    Pay Bills
    Click Element    ${SWITCH_REMIND}
    Wait Until Element Is Visible    ${TXT_REMIND_DATE}    5s
    Save Task
    Verify Task Is Created    Pay Bills

MOB-03 Create Task With Empty Title
    [Documentation]    Negative: ไม่ใส่ชื่อ ต้องไม่บันทึกและค้างอยู่หน้าเดิม
    Wait Until Element Is Visible    ${BTN_ADD_MAIN}    15s
    Click Element    ${BTN_ADD_MAIN}
    Input Task Title    ${EMPTY}
    Save Task
    Element Should Be Visible    ${TXT_TITLE_INPUT}

MOB-04 Edit Existing Task
    [Documentation]    แก้ชื่อ Task เดิม ชื่อในหน้าหลักต้องเปลี่ยน
    Add New Task    Task 1
    Verify Task Is Created    Task 1
    Click Element    ${LBL_TASK_NAME}
    Input Task Title    Task 1 Updated
    Save Task
    Verify Task Is Created    Task 1 Updated

MOB-05 Delete Task By Swipe
    [Documentation]    ปัดลบ Task ต้องหายไป มีข้อความ Deleted และแสดงหน้าว่าง
    Add New Task    Delete Me
    Verify Task Is Created    Delete Me
    Swipe Task To Delete
    Wait Until Page Contains Element    xpath=//*[contains(@text,'Deleted')]    10s
    Wait Until Element Is Visible    ${LBL_EMPTY_LIST}    10s

MOB-06 Undo Delete
    [Documentation]    ลบแล้วกด UNDO ต้องได้ Task กลับมา
    Add New Task    Undo Me
    Verify Task Is Created    Undo Me
    Swipe Task To Delete
    Wait Until Element Is Visible    ${BTN_UNDO}    10s
    Click Element    ${BTN_UNDO}
    Verify Task Is Created    Undo Me

MOB-07 Turn On Night Mode
    [Documentation]    เปิด Night Mode ใน Settings ต้องเห็นข้อความ Night mode is on
    Open More Options
    Click Element    ${MENU_SETTINGS}
    Wait Until Element Is Visible    ${CHK_NIGHT_MODE}    10s
    Click Element    ${CHK_NIGHT_MODE}
    Wait Until Page Contains    Night mode is on    10s

MOB-08 Open About Page
    [Documentation]    เปิดหน้า About ต้องแสดงข้อความ Made by Avjinder
    Open More Options
    Click Element    ${MENU_ABOUT}
    Wait Until Page Contains    Made by Avjinder    10s
