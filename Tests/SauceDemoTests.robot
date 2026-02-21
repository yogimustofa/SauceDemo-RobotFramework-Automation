*** Settings ***
Resource    ../Resources/PageObjects/LoginPage.robot
Resource    ../Resources/PageObjects/ProductPage.robot
Resource    ../Resources/PageObjects/CartPage.robot
Test Teardown    Close Browser

*** Test Cases ***
Skenario 1: Fitur Login (Invalid & Valid)
    [Tags]    Login
    Buka Halaman Login
    Input Kredensial    wrong_user    wrong_pass
    Validasi Error Login    Username and password do not match
    Input Kredensial    standard_user    secret_sauce
    Validasi Halaman Products Tampil

Skenario 2: Validasi Produk Dan Add To Cart
    [Tags]    Product
    Buka Halaman Login
    Input Kredensial    standard_user    secret_sauce
    Validasi Komponen Produk
    Tambah Produk Ke Cart    sauce-labs-backpack
    Verifikasi Badge Cart    1
    Buka Keranjang
    Element Should Contain    class:inventory_item_name    Sauce Labs Backpack

Skenario 3: Checkout Flow Dan Logout
    [Tags]    Checkout
    Buka Halaman Login
    Input Kredensial    standard_user    secret_sauce
    Tambah Produk Ke Cart    sauce-labs-bike-light
    Buka Keranjang
    # Langkah krusial: klik checkout sebelum cek error
    Proses Checkout Tanpa Data
    Isi Data Checkout Dan Selesai
    Lakukan Logout
    Verifikasi Logout Berhasil

