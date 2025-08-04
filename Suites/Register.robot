*** Settings ***
Resource    ../Pages/RegisterPage.robot
Resource    ../Pages/LoginPage.robot
Resource    ../conf/Setup.robot
Suite Setup      Open browser setup

*** Test Cases ***
Inscription d'un nouveau compte
    [Documentation]     Test d'inscription d'un nouvel utilisateur
    [Tags]      RBF001
    # JDD?!
    GIVEN L'utilisateur est sur la page d'inscription
    WHEN il remplit tous les champs du formulaire
    AND il clique sur le bouton "continuer"
    THEN le compte de l'utilisateur est créé avec succès

Se connecter avec des identifiants valides
    [Documentation]     Test de connexion d'un utilisateur avec des identifiants valides
    [Tags]      RBF002
    GIVEN L'utilisateur est sur la page de login
    WHEN il entre un email et un password valide
    AND clique sur le bouton "Login"
    THEN l'utilisateur est bien connecté 
 