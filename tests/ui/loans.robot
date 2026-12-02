*** Settings ***
Documentation    Loan application UI checks.
Resource         ../../resources/ui.resource
Test Setup       Run Keywords    Open BuggyBank    AND    Login As New Demo User
Test Teardown    Close Browser

*** Test Cases ***
TC-LOAN-001 Loan Amount Must Be Multiple Of 1000
    Go To    ${BASE_URL}/loans
    Wait Until Element Is Visible    css:[data-testid="loan-amount"]
    Input Text    css:[data-testid="loan-amount"]    5500
    Select From List By Value    css:[data-testid="loan-term"]    12
    Input Text    css:[data-testid="loan-income"]    30000
    Click Element    css:[data-testid="loan-submit"]
    Element Text Should Be    css:[data-testid="loan-amount-error"]
    ...    Loan amount must be in multiples of ₱1,000.00.
