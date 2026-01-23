*** Settings ***
Library     CamundaLibrary


*** Test Cases ***
Starte Reisekostenprozess
    VAR    &{reisedaten}
    ...    beginn_datum=2024-07-01
    ...    ende_datum=2024-07-10
    ...    ziel_ort=Paris
    ...    privathaushalt=True
    ...    mahlzeiten=False
    ...    reiseart=Geschäftlich
    ...    gestellte_mahlzeiten=True
    ...    bemerkung=Keine besonderen Bemerkungen.
    VAR    &{variables}    antrag=${reisedaten}
    Start Process    transfere_data    variables=${variables}
