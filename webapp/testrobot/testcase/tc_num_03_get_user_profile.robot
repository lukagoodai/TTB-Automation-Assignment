*** Settings ***
Resource    ../Resource/import.robot

*** Test Cases ***
Get User Profile Success
    [Documentation]    Verify get user profile success (ID = 12)
    Get User Profile Success    12

Get User Profile Not Found
    [Documentation]    Verify API return 404 when user not exist
    Get User Profile Not Found    1234