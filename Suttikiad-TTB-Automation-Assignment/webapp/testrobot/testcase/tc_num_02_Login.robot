*** Settings ***
Resource          ../Resource/import.robot
Test Teardown     Close Browser

*** Test Cases ***
Login success
    [Documentation]    To verify that users can login successfully when input a correct username and password.
    Open Login Page
    Input Credentials And Login    tomsmith    SuperSecretPassword!
    Verify Flash Message           You logged into a secure area!
    Location Should Contain        /secure
    Logout From Secure Area
    Login Page Should Be Open
    Verify Flash Message           You logged out of the secure area!

Login failed - Password incorrect
    [Documentation]    To verify that users can login unsuccessfully when they input a correct username but wrong password.
    Open Login Page
    Input Credentials And Login    tomsmith    Password!
    Verify Flash Message           Your password is invalid!
    Login Page Should Be Open

Login failed - Username not found
    [Documentation]    To verify that users can login unsuccessfully when they input a username that did not exist.
    Open Login Page
    Input Credentials And Login    tomholland    Password!
    Verify Flash Message           Your username is invalid!
    Login Page Should Be Open
