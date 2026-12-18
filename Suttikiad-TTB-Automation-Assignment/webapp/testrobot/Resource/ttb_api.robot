*** Settings ***
Library    RequestsLibrary
Library    Collections
Library    OperatingSystem

*** Variables ***
${BASE_URL}    https://reqres.in

*** Keywords ***
Create API Session
    [Documentation]    สร้าง session ถ้ามี environment variable REQRES_API_KEY จะส่งเป็น header x-api-key ให้
    ${api_key}=    Get Environment Variable    REQRES_API_KEY    default=${EMPTY}
    &{headers}=    Create Dictionary
    IF    '${api_key}' != ''
        Set To Dictionary    ${headers}    x-api-key=${api_key}
    END
    Create Session    reqres    ${BASE_URL}    headers=${headers}

Get Profile Expect Status
    [Documentation]    ยิง GET /api/users/{id} และเช็ก status code ที่คาดไว้
    [Arguments]    ${user_id}    ${expected_status}
    Create API Session
    # expected_status ทำให้ 404 ไม่ถูกมองว่าเป็น error (ค่าเริ่มต้นจะ fail ถ้าไม่ใช่ 2xx)
    ${response}=    GET On Session    reqres    /api/users/${user_id}    expected_status=${expected_status}
    RETURN    ${response}

Get User Profile Success
    [Arguments]    ${user_id}
    ${response}=    Get Profile Expect Status    ${user_id}    200
    ${json}=    Set Variable    ${response.json()}
    Should Be Equal As Integers    ${json['data']['id']}    ${user_id}
    Should Be Equal    ${json['data']['email']}         rachel.howell@reqres.in
    Should Be Equal    ${json['data']['first_name']}    Rachel
    Should Be Equal    ${json['data']['last_name']}     Howell
    Should Be Equal    ${json['data']['avatar']}        https://reqres.in/img/faces/12-image.jpg

Get User Profile Not Found
    [Arguments]    ${user_id}
    ${response}=    Get Profile Expect Status    ${user_id}    404
    ${json}=    Set Variable    ${response.json()}
    Should Be Empty    ${json}
