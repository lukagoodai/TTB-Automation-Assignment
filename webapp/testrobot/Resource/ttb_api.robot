*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}    https://reqres.in


*** Keywords ***
# =========================
# 🔹 Page Layer (API Object)
# =========================
Create API Session
    Create Session    reqres    ${BASE_URL}

Get User By ID
    [Arguments]    ${user_id}
    ${response}=    GET On Session    reqres    /api/users/${user_id}
    RETURN    ${response}


# =========================
# 🔹 Business Logic Layer
# =========================
Get User Profile Success
    [Arguments]    ${user_id}
    Create API Session
    ${response}=    Get User By ID    ${user_id}

    Should Be Equal As Integers    ${response.status_code}    200

    ${json}=    Set Variable    ${response.json()}

    Should Be Equal As Integers    ${json['data']['id']}    12
    Should Be Equal    ${json['data']['email']}    rachel.howell@reqres.in
    Should Be Equal    ${json['data']['first_name']}    Rachel
    Should Be Equal    ${json['data']['last_name']}    Howell
    Should Be Equal    ${json['data']['avatar']}    https://reqres.in/img/faces/12-image.jpg


Get User Profile Not Found
    [Arguments]    ${user_id}
    Create API Session
    ${response}=    Get User By ID    ${user_id}

    Should Be Equal As Integers    ${response.status_code}    404

    ${json}=    Set Variable    ${response.json()}
    Should Be Empty    ${json}