*** Settings ***
Resource        technical.resource

Keyword Tags    functional


*** Keywords ***
Login Mit Benutzer Und Passwort
    [Arguments]    ${benutzer}    ${passwort}
    Benutzernamen Eingeben    ${benutzer}

    GROUP    Zu Passwort navigieren
        TAB Taste Drücken
    END

    Passwort Eingeben    ${passwort}
    ENTER Taste Drücken

Benutzernamen Eingeben
    [Arguments]    ${benutzer}
    Text in aktuellem Feld setzen    ${benutzer}

Passwort Eingeben
    [Arguments]    ${passwort}
    Text in aktuellem Feld setzen    ${passwort}
