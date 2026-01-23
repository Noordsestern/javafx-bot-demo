*** Settings ***
Resource    application/business.resource
Resource    tasks.resource

Task Setup    Starte Application
Task Teardown    Cleanup After Task

*** Variables ***
&{REISEDATEN_BEISPIEL}
...    beginn_datum=2024-07-01
...    ende_datum=2024-07-10
...    ziel_ort=Paris
...    privathaushalt=True
...    mahlzeiten=False
...    reiseart=Geschäftlich
...    gestellte_mahlzeiten=True
...    bemerkung=Keine besonderen Bemerkungen.


*** Tasks ***
Reiseantrag Bearbeiten
    Einloggen
    Reiseantrag ausfüllen    ${REISEDATEN_BEISPIEL}

