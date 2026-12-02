*** Settings ***
Documentation    Authentication API checks.
Resource         ../../resources/api.resource
Suite Setup      Create BuggyBank Session

*** Test Cases ***
TC-API-001 Accounts Without Token Returns 401
    ${resp}=    GET On Session    api    /api/accounts    expected_status=401
    Should Be Equal    ${resp.json()}[error][code]       UNAUTHORIZED
    Should Be Equal    ${resp.json()}[error][message]    Authentication required.
