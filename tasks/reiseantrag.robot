*** Settings ***
Resource            ../resources/application/business.resource
Resource            ../resources/tasks.resource

Task Setup          Starte Application
Task Teardown       Cleanup After Task


*** Variables ***
&{antrag}
...             beginn_datum=2024-07-01
...             ende_datum=2024-07-10
...             ziel_ort=Paris
...             privathaushalt=True
...             mahlzeiten=False
...             reiseart=Geschäftlich
...             gestellte_mahlzeiten=True
...             bemerkung=Keine besonderen Bemerkungen.


*** Tasks ***
Reiseantrag Ausfüllen
    Einloggen
    Reiseantrag ausfüllen    ${antrag}
