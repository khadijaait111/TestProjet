*** Settings ***
# Library     SeleniumLibrary
# Resource    ../conf/ImportRessources.robot
Resource    ../Pages/RegisterPage.robot
Resource    ../conf/Setup.robot
Test Setup      Open browser setup

*** Test Cases ***
Inscription d'un nouveau compte
    [Documentation]     Test d'inscription d'un nouvel utilisateur
    [Tags]      RBF001
    GIVEN L'utilisateur est sur la page d'inscription
    WHEN il remplit tous les champs du formulaire
    AND il clique sur le bouton "continuer"
    THEN le compte de l'utilisateur est créé avec succès

