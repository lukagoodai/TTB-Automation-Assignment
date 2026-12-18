*** Settings ***
Library    ../lib/simple_cipher.py

*** Test Cases ***
Example From Assignment
    [Documentation]    ตัวอย่างในโจทย์: VTAOG, k=2 ต้องได้ TRYME
    ${result}=    Simple Cipher    VTAOG    2
    Should Be Equal    ${result}    TRYME

Wrap Around From A To Z
    [Documentation]    ถอยหลังจาก A ต้องวนไปที่ Z
    ${result}=    Simple Cipher    A    1
    Should Be Equal    ${result}    Z

K Is Zero
    [Documentation]    k=0 ข้อความต้องเหมือนเดิม
    ${result}=    Simple Cipher    HELLO    0
    Should Be Equal    ${result}    HELLO

K Larger Than 26
    [Documentation]    k=28 เท่ากับ k=2 (วนครบรอบ 26)
    ${result}=    Simple Cipher    VTAOG    28
    Should Be Equal    ${result}    TRYME
