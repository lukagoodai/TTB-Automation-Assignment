*** Settings ***
Library    Collections

*** Variables ***
@{LIST_A}      1    2    3    5    6    8    9
@{LIST_B}      3    2    1    5    6    0
@{EXPECTED}    1    2    3    5    6

*** Test Cases ***
Check Duplicate Items
    [Documentation]    หาค่าที่ซ้ำกันระหว่าง List A และ List B แล้วเก็บใน list ใหม่
    ${result}=    Get Duplicate Items    ${LIST_A}    ${LIST_B}
    Log To Console    \nDuplicate items: ${result}
    Lists Should Be Equal    ${result}    ${EXPECTED}

*** Keywords ***
Get Duplicate Items
    [Arguments]    ${list_a}    ${list_b}
    ${duplicates}=    Create List
    FOR    ${item}    IN    @{list_a}
        ${found}=    Run Keyword And Return Status
        ...    List Should Contain Value    ${list_b}    ${item}
        IF    ${found}
            Append To List    ${duplicates}    ${item}
        END
    END
    RETURN    ${duplicates}
