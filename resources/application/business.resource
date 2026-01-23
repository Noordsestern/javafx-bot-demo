*** Settings ***
Library    Process
Resource    functional.resource

*** Variables ***
${TAB_DELAY}    0.2s

${APPLICATION_STARTUP_DELAY}    2s
${APPLICATION_PROCESS}    None

*** Keywords ***
Starte Application
    ${local_process}    Process.Start Process    java -jar path/to/your/application.jar
    VAR    ${APPLICATION_PROCESS}    ${local_process}    scope=TASK
    Sleep    ${APPLICATION_STARTUP_DELAY}

Schließe Application
    Process.Terminate Process    ${APPLICATION_PROCESS}

Einloggen
    VAR    ${benutzer}    testuser
    VAR    ${passwort: Secret}    secret

    Login Mit Benutzer Und Passwort    ${benutzer}    ${passwort}

Reiseantrag ausfüllen
    [Arguments]    ${reisedaten}
    TAB Taste Drücken

    GROUP    Reiseart auswählen
        SPACE Taste Drücken
        DOWN Taste Drücken
        ENTER Taste Drücken
    END

    TAB Taste Drücken

    GROUP    Beginn Datum eingeben
        Text in aktuellem Feld setzen    ${reisedaten['beginn']}
        Sleep   ${TAB_DELAY}
    END

    TAB Taste Drücken

    GROUP    Ende Datum eingeben
        Text in aktuellem Feld setzen    ${reisedaten['ende']}
        Sleep   ${TAB_DELAY}
    END
        
    TAB Taste Drücken

    GROUP    Zielort eingeben
        Text in aktuellem Feld setzen    ${reisedaten['zielort']}
        Sleep   ${TAB_DELAY}
    END

    TAB Taste Drücken

    GROUP   Privathaushalt Checkbox setzen
        IF    "${reisedaten[privathaushalt]}" == "True"    SPACE Taste Drücken
        Sleep   ${TAB_DELAY}
    END

    TAB Taste Drücken
    TAB Taste Drücken

    GROUP    Mahlzeiten Checkbox setzen
        IF    "${reisedaten[mahlzeiten]}" == "True"    SPACE Taste Drücken
        Sleep   ${TAB_DELAY}
    END
    
    TAB Taste Drücken

    GROUP    Bemerkung eingeben
        Text in aktuellem Feld setzen    ${reisedaten['bemerkung']}
        Sleep   ${TAB_DELAY}
    END

    Press Keys    CTRL   TAB
    ENTER Taste Drücken
    
