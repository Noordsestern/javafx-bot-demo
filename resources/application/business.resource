*** Settings ***
Library         Process
Resource        functional.resource

Keyword Tags    business    application


*** Variables ***
${TAB_DELAY}                    0.2s

${APPLICATION_STARTUP_DELAY}    2s
${APPLICATION_PROCESS}          None


*** Keywords ***
Starte Application
    [Tags]    robot:flatten
    ${local_process}    Process.Start Process
    ...    /home/markus/repos/imbus/camunda7-rpa-example/apps/legacy-desktop-app/build/image/bin/legacy-desktop-app
    VAR    ${APPLICATION_PROCESS}    ${local_process}    scope=TASK
    Sleep    ${APPLICATION_STARTUP_DELAY}

Schließe Application
    [Tags]    robot:flatten
    ${result}    Process.Terminate Process    ${APPLICATION_PROCESS}
    Log    ${result.stdout}

Einloggen
    VAR    ${benutzer}    admin
    VAR    ${passwort}    admin

    Login Mit Benutzer Und Passwort    ${benutzer}    ${passwort}
    Sleep    ${TAB_DELAY}

Reiseantrag ausfüllen
    [Arguments]    ${reisedaten}
    TAB Taste Drücken
    Sleep    ${TAB_DELAY}

    GROUP    Reiseart auswählen
        SPACE Taste Drücken
        DOWN Taste Drücken
        ENTER Taste Drücken
        Sleep    ${TAB_DELAY}
    END

    TAB Taste Drücken

    GROUP    Beginn Datum eingeben
        Text in aktuellem Feld setzen    ${reisedaten['beginn_datum']}
        Sleep    ${TAB_DELAY}
    END

    TAB Taste Drücken

    GROUP    Ende Datum eingeben
        Text in aktuellem Feld setzen    ${reisedaten['ende_datum']}
        Sleep    ${TAB_DELAY}
    END

    TAB Taste Drücken

    GROUP    Zielort eingeben
        Text in aktuellem Feld setzen    ${reisedaten['ziel_ort']}
        Sleep    ${TAB_DELAY}
    END

    TAB Taste Drücken

    GROUP    Privathaushalt Checkbox setzen
        IF    "${reisedaten['privathaushalt']}" == "True"    SPACE Taste Drücken
        Sleep    ${TAB_DELAY}
    END

    TAB Taste Drücken
    TAB Taste Drücken

    GROUP    Mahlzeiten Checkbox setzen
        IF    "${reisedaten['mahlzeiten']}" == "True"    SPACE Taste Drücken
        Sleep    ${TAB_DELAY}
    END

    TAB Taste Drücken

    GROUP    Bemerkung eingeben
        Text in aktuellem Feld setzen    ${reisedaten['bemerkung']}
        Sleep    ${TAB_DELAY}
    END

    Press Keys    CTRL    TAB
    ENTER Taste Drücken
