*** Settings ***
Resource    technical.resource

*** Keywords ***
Login Mit Benutzer Und Passwort
    [Arguments]    ${benutzer}    ${passwort}
    Benutzernamen Eingeben    ${benutzer}

    GROUP    Zu Passwort navigieren
        TAB Taste Drücken
    END

    Passwort Eingeben    ${passwort}

    ENTER Taste Drücken
    Log    Logged in successfully.

Benutzernamen Eingeben
    [Arguments]    ${benutzer}
    Text in aktuellem Feld setzen    ${benutzer}

Passwort Eingeben
    [Arguments]    ${passwort}
    Text in aktuellem Feld setzen    ${passwort}

