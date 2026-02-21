*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${LOGIN_URL}      https://www.saucedemo.com
${USER_INPUT}     id:user-name
${PASS_INPUT}     id:password
${LOGIN_BTN}      id:login-button
${ERROR_MSG}      css:h3[data-test="error"]

*** Keywords ***
Buka Halaman Login
    ${chrome_options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${chrome_options}    add_argument    --incognito
    # Jika masih ada pop-up, tambah baris di bawah ini:
    Call Method    ${chrome_options}    add_argument    --disable-notifications
    
    Create Webdriver    Chrome    options=${chrome_options}
    Go To    ${LOGIN_URL}
    Maximize Browser Window


Input Kredensial
    [Arguments]    ${user}    ${pass}
    Input Text     ${USER_INPUT}    ${user}
    Input Password    ${PASS_INPUT}     ${pass}
    Click Button   ${LOGIN_BTN}


Validasi Error Login
    [Arguments]    ${pesan_error}
    Wait Until Element Is Visible    ${ERROR_MSG}
    Element Should Contain           ${ERROR_MSG}    ${pesan_error}

Verifikasi Logout Berhasil
    Element Should Be Visible    ${LOGIN_BTN}