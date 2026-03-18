*** Settings ***
Resource    ../Resource/import.robot

*** Variables ***
${UPPER_ALPHABET}    ABCDEFGHIJKLMNOPQRSTUVWXYZ

*** Keywords ***
Simple Cipher Decrypt
    [Arguments]    ${encrypted}    ${k}
    ${decrypted}=    Set Variable    ${EMPTY}
    ${k}=            Convert To Integer    ${k}
    ${length}=       Get Length    ${encrypted}

    FOR    ${i}    IN RANGE    ${length}
        # ดึงตัวอักษรทีละตัว
        ${char}=        Get Substring    ${encrypted}    ${i}    ${i+1}
        
        # ใช้ Logic การหมุน Wheel ทวนเข็มนาฬิกา (Modulo 26)
        ${new_char}=    Evaluate    chr((ord('${char}') - ord('A') - ${k}) % 26 + ord('A'))
        
        # ต่อ String แบบไม่มีช่องว่าง
        ${decrypted}=   Catenate    SEPARATOR=    ${decrypted}    ${new_char}
    END
    
    RETURN    ${decrypted}

*** Test Cases ***
Verify Exercise 6
    [Documentation]    Test case for alphabet wheel cipher
    ${result}=    Simple Cipher Decrypt    VTAOG    2
    Should Be Equal    ${result}    TRYME
    Log To Console    \nResult is: ${result}