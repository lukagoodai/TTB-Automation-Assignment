*** Settings ***
Library        SeleniumLibrary
Library         AppiumLibrary
Library        pabot.PabotLib
Library        RequestsLibrary
Library        REST
Library        JSONLibrary
Library        Pdf2TextLibrary
Library        DatabaseLibrary
Library        OperatingSystem
Library        Collections
Library        DateTime
Library        String
Library        DebugLibrary
Library        ${CURDIR}/../resources/custom_library/custom_appium.py

# --- Resource Files ---
Resource       ${CURDIR}/ttb_page.robot