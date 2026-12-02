*** Settings ***
Library     RequestsLibrary
Resource    common.resource

*** Keywords ***
Create BuggyBank Session
    [Documentation]    Session that sends X-BuggyBank-Mode on every request.
    ${headers}=    Create Dictionary    X-BuggyBank-Mode=${MODE}
    Create Session    api    ${BASE_URL}    headers=${headers}    verify=${True}

Create Demo User
    [Documentation]    Creates a throwaway user through POST /api/auth/demo.
    ...                Returns its username and password, so no real credentials are needed.
    Create BuggyBank Session
    ${resp}=    POST On Session    api    /api/auth/demo    expected_status=201
    RETURN    ${resp.json()}[user][username]    ${resp.json()}[password]
