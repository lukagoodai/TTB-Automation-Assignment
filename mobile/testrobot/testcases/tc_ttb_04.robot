*** Settings ***
Resource  ../resources/import.robot
Test Setup        Open Todo Application
Test Teardown     Close Application

*** Test Cases ***
TC-01 Create Task with Reminder
    [Documentation]    ทดสอบสร้างรายการใหม่พร้อมเปิดการแจ้งเตือน
    Click Element      ${BTN_ADD_MAIN}
    Input Task Title   Buy Milk
    Click Element      ${SWITCH_REMIND}
    Save Task
    Verify Task Is Created    Buy Milk

TC-02 Create Task with Empty Title
    [Documentation]    Negative Test: ตรวจสอบว่าระบบต้องไม่บันทึกหากชื่อว่าง
    Click Element      ${BTN_ADD_MAIN}
    Input Task Title   ${EMPTY}
    Save Task
    Element Should Be Visible    ${TXT_TITLE_INPUT}

TC-03 Edit Existing Task
    [Documentation]    ทดสอบการแก้ไขชื่อรายการ
    Click Element      ${BTN_ADD_MAIN}
    Input Task Title   Task 1
    Save Task
    Wait Until Element Is Visible    ${LBL_TASK_NAME}
    Click Element      ${LBL_TASK_NAME}
    Input Task Title   Task 1 Updated
    Save Task
    Verify Task Is Created    Task 1 Updated

TC-04 Delete Task by Swiping
    [Documentation]    ทดสอบลบรายการด้วยการ Swipe
    Click Element      ${BTN_ADD_MAIN}
    Input Task Title   Delete Me
    Save Task
    Swipe To Delete Task
    Wait Until Page Does Not Contain    Delete Me    10s

TC-05 Verify Change Theme Feature
    [Documentation]    ทดสอบการเข้าถึงเมนูเปลี่ยน Theme
    Change App Theme