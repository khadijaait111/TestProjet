*** Settings ***
Library     SeleniumLibrary
Resource    ../conf/ImportRessources.robot

*** Variables ***
${Xpath.email}      //input[@id="input-email"]
${Xpath.password}      //input[@id="input-password"]
${Xpath.login}      //input[@type="submit"]

*** Keywords ***
L'utilisateur est sur la page de login
        SeleniumLibrary.Go To   ${LOGIN_URL}

il entre un email et un password valide
        SeleniumLibrary.Input Text  ${Xpath.email}  ${EMAIL}
        SeleniumLibrary.Input Password  ${Xpath.password}  ${PASSWORD}

clique sur le bouton "Login"
        SeleniumLibrary.Click Button  ${Xpath.login}

l'utilisateur est bien connecté
        SeleniumLibrary.Page Should Contain  My Account