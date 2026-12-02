*** Settings ***
Library     SeleniumLibrary
Resource    common.resource
Resource    api.resource

*** Keywords ***
Open BuggyBank
    [Documentation]    Opens the site with the bug mode cookie set.
    Open Browser    ${BASE_URL}/login    ${BROWSER}
    Add Cookie    bb_mode    ${MODE}
    Reload Page

Login As
    [Arguments]    ${username}    ${password}
    Wait Until Element Is Visible    css:[data-testid="login-identifier"]
    Input Text        css:[data-testid="login-identifier"]    ${username}
    Input Password    css:[data-testid="login-password"]      ${password}
    Click Element     css:[data-testid="login-submit"]
    Wait Until Location Contains    /dashboard

Login As New Demo User
    ${username}    ${password}=    Create Demo User
    Login As    ${username}    ${password}
