*** Settings ***
Library        SeleniumLibrary
Library        String
Library        OperatingSystem
Library        Collections
Library        DatabaseLibrary
Library        pymysql
Library        DateTime
Library        JSONLibrary
Library        ExcelLibrary
Library        ExcelRobot
Library        RequestsLibrary

#api
Resource       ${CURDIR}/ttb_api.robot
#feature
Resource       ${CURDIR}/ttb_page.robot



