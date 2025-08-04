*** Settings ***
Library     SeleniumLibrary
Resource    ../conf/ImportRessources.robot


*** Variables ***
${FIRST_NAME}       Abir
${LAST_NAME}        Ait
${EMAIL}            khadijaait101@gmail.com
${TELEPHONE}        0601020304
${PASSWORD}         pass@123
${PASSWORD_CONF}         pass@123

${xpath.firstname}      //input[@id="input-firstname"]
${xpath.lastname}      //input[@id="input-lastname"]
${xpath.email}      //input[@id="input-email"]
${xpath.phone}      //input[@id="input-telephone"]
${xpath.password}      //input[@id="input-password"]
${xpath.password_conf}      //input[@id="input-confirm"]
${xpath.checkbox}      //input[@type="checkbox"]
${xpath.continuer}      //input[@type="submit"]

*** Keywords ***
L'utilisateur est sur la page d'inscription
        SeleniumLibrary.Go To   ${REGISTER_URL}

il remplit tous les champs du formulaire
        SeleniumLibrary.Input Text  ${xpath.firstname}  ${FIRST_NAME}
        SeleniumLibrary.Input Text  ${xpath.lastname}  ${LAST_NAME}
        SeleniumLibrary.Input Text  ${xpath.email}  ${EMAIL}
        SeleniumLibrary.Input Text  ${xpath.phone}  ${TELEPHONE}
        SeleniumLibrary.Input Password  ${xpath.password}  ${PASSWORD}
        SeleniumLibrary.Input Password  ${xpath.password_conf}  ${PASSWORD_CONF}
        SeleniumLibrary.Select Checkbox  ${xpath.checkbox}

il clique sur le bouton "continuer"
        SeleniumLibrary.Click Button  ${xpath.continuer}

le compte de l'utilisateur est créé avec succès
        SeleniumLibrary.Page Should Contain  Your Account Has Been Created! 

