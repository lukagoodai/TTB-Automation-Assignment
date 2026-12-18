*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}                  http://the-internet.herokuapp.com/login
# เปลี่ยนเป็น headlesschrome ได้ตอนรัน: -v BROWSER:headlesschrome
${BROWSER}              chrome

# --- Locators ---
${TXT_USERNAME}         id:username
${TXT_PASSWORD}         id:password
${BTN_LOGIN}            css:button[type='submit']
${BTN_LOGOUT}           css:a.button.secondary
${MSG_FLASH}            id:flash

*** Keywords ***
Open Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Login Page Should Be Open

Login Page Should Be Open
    [Documentation]    เช็กว่าอยู่หน้า Login (URL มี /login และมีปุ่ม Login)
    Wait Until Element Is Visible    ${BTN_LOGIN}    timeout=10s
    Location Should Contain          /login

Input Credentials And Login
    [Arguments]    ${username}    ${password}
    Input Text     ${TXT_USERNAME}    ${username}
    Input Text     ${TXT_PASSWORD}    ${password}
    Click Button   ${BTN_LOGIN}

Logout From Secure Area
    Click Element    ${BTN_LOGOUT}

Verify Flash Message
    [Arguments]    ${expected_msg}
    Wait Until Element Is Visible    ${MSG_FLASH}    timeout=5s
    Element Should Contain           ${MSG_FLASH}    ${expected_msg}
