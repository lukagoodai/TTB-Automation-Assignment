*** Settings ***
# รวม library และ resource ที่ใช้ในโปรเจกต์นี้ (เหลือเฉพาะที่ใช้จริง)
Library        SeleniumLibrary
Library        RequestsLibrary
Library        Collections
Library        OperatingSystem

Resource       ${CURDIR}/ttb_api.robot
Resource       ${CURDIR}/ttb_page.robot
