*** Settings ***
Documentation     Test d'exemple pour valider l'image et la production du rapport JUnit.

*** Test Cases ***
Addition
    ${resultat}=    Evaluate    1 + 1
    Should Be Equal As Integers    ${resultat}    2
