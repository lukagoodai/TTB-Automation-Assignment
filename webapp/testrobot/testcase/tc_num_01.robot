*** Settings ***
Library    Collections

*** Variables ***
@{LIST_A}    1    2    3    5    6    8    9
@{LIST_B}    3    2    1    5    6    0

*** Test Cases ***
Check Duplicate Items (Keep Order)
    ${result}=    Get Duplicate Items Keep Order    ${LIST_A}    ${LIST_B}
    Log    Duplicate items: ${result}

*** Keywords ***
Get Duplicate Items Keep Order
    [Arguments]    ${list_a}    ${list_b}
    ${duplicates}=    Create List
    FOR    ${item}    IN    @{list_a}
        Run Keyword If    '${item}' in ${list_b}    Append To List    ${duplicates}    ${item}
    END
    [Return]    ${duplicates}