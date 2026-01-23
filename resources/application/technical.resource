*** Settings ***
Library    RPA.Desktop

Keyword Tags    robot:flatten    technical

*** Keywords ***
Alles im aktuellen Textfeld markieren
    Press Keys    CTRL   A

${KEY_NAME} Taste Drücken
    [Documentation]    Beispiel:
    ...    DELETE     Taste Drücken
    Press Keys    ${KEY_NAME}

Text Eingeben
    [Arguments]    ${text}
    Type Text    ${text}

Text in aktuellem Feld setzen
    [Arguments]    ${text}
    Aktuelles Textfeld leeren
    Text Eingeben    ${text}


Aktuelles Textfeld leeren
    Alles im aktuellen Textfeld markieren
    DELETE Taste Drücken