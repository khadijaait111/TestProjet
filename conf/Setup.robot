*** Settings ***
Resource    ../conf/ImportRessources.robot

***Keywords ***
open browser setup
    SeleniumLibrary.Open Browser    ${URL}  ${BROWSER}  
    SeleniumLibrary.Maximize Browser Window  
    # sleep       5s
    # Close Browser  
