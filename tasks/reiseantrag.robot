*** Settings ***
Resource            ../resources/application/business.resource
Resource            ../resources/suite_tasks.resource
Library             json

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

${PROD}         ${TRUE}


*** Tasks ***
Reiseantrag Ausfüllen
    Einloggen
    IF    "${PROD}" == "True"
        ${antrag}    Loads    ${antrag}
    END
    Reiseantrag ausfüllen    ${antrag}
