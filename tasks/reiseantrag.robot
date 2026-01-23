*** Settings ***
Resource    application/business.resource

*** Variables ***
&{REISEDATEN_BEISPIEL}
...    beginn_datum=2024-07-01
...    ende_datum=2024-07-10
...    ziel_ort=Paris
...    privathaushalt=True
...    reiseart=Geschäftlich
...    gestellte_mahlzeiten=True
...    bemerkungen=Keine besonderen Bemerkungen.


*** Tasks ***
Reiseantrag Bearbeiten
    [Setup]    Starte Application
    Einloggen
    Reiseantrag ausfüllen    ${REISEDATEN_BEISPIEL}