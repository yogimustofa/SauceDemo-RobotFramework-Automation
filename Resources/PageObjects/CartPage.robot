*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BTN_CHECKOUT}     id:checkout
${FIRST_NAME}       id:first-name
${LAST_NAME}        id:last-name
${POSTAL_CODE}      id:postal-code

# Ganti locator ke data-test agar lebih akurat
${BTN_CONTINUE}     css:*[data-test="continue"]
${BTN_FINISH}       css:*[data-test="finish"]
${MSG_COMPLETE}     class:complete-header
${MENU_BTN}         id:react-burger-menu-btn
${LOGOUT_LINK}      id:logout_sidebar_link

*** Keywords ***
Proses Checkout Tanpa Data
# Tunggu dan Klik tombol Checkout di halaman Cart
    Wait Until Element Is Visible    id:checkout    10s
    Click Button    id:checkout
# Sekarang kita di halaman 'Checkout: Your Information'
# Klik Continue tanpa isi data untuk memicu error
    Wait Until Element Is Visible    id:continue    10s
    Click Button    id:continue
# Verifikasi pesan error muncul
    Wait Until Element Is Visible    css:*[data-test="error"]    10s
    Element Should Contain    css:*[data-test="error"]    First Name is required

Isi Data Checkout Dan Selesai
# Isi data valid di halaman yang sama
    Input Text    id:first-name     Yogi
    Input Text    id:last-name      QA
    Input Text    id:postal-code    12345
    Click Button  id:continue
# Di halaman Overview, klik Finish
    Wait Until Element Is Visible    id:finish    10s
    Click Button  id:finish
    Wait Until Element Is Visible    class:complete-header    10s
    Element Should Contain    class:complete-header    Thank you for your order!

Lakukan Logout
    Click Button    ${MENU_BTN}
# Tunggu menu sidebar terbuka
    Wait Until Element Is Visible    ${LOGOUT_LINK}    10s
    Click Element    ${LOGOUT_LINK}
