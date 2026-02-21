*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${TITLE_PAGE}       class:title
${BTN_ADD_CART}     xpath=//button[text()='Add to cart']
${CART_BADGE}       class:shopping_cart_badge
${CART_LINK}        class:shopping_cart_link

*** Keywords ***
Validasi Halaman Products Tampil
    Element Should Contain    ${TITLE_PAGE}    Products

Validasi Komponen Produk
    Element Should Be Visible    class:inventory_item_name
    Element Should Be Visible    class:inventory_item_price
    Element Should Be Visible    ${BTN_ADD_CART}

Tambah Produk Ke Cart
    [Arguments]    ${id_produk}
    Click Button    id:add-to-cart-${id_produk}

Verifikasi Badge Cart
    [Arguments]    ${jumlah}
    Element Should Contain    ${CART_BADGE}    ${jumlah}

Buka Keranjang
    Click Link    ${CART_LINK}
