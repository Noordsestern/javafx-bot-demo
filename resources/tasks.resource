*** Settings ***
Resource    application/business.resource

*** Keywords ***
Cleanup After Task
    IF    $TEST_STATUS == 'FAIL'
        Take Screenshot
    END
    Schließe Application