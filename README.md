# SauceDemo Web Automation - Robot Framework

Project ini dibuat untuk memenuhi technical assessment pengujian fitur utama pada website SauceDemo (https://www.saucedemo.com) menggunakan Robot Framework dan SeleniumLibrary.

## 📂 Project Structure
- Resources/ : Menyimpan Page Objects (Locators & Reusable Keywords) agar script lebih modular.
- Tests/     : Menyimpan main test suites (Scenario pengujian).
- Results/   : Folder output untuk log.html dan report.html setelah test dijalankan.

## 🛠️ Prerequisites
Pastikan Python 3.x sudah terinstall, kemudian install library berikut melalui terminal:
1. pip install robotframework
2. pip install robotframework-seleniumlibrary
3. pip install webdriver-manager

## 🚀 How to Run
Buka terminal/CMD di root folder project, lalu jalankan command:
py -m robot -d Results Tests/SauceDemoTests.robot

## 📝 Technical Notes
- Browser Automation dijalankan menggunakan **Chrome Incognito Mode**. Hal ini dilakukan untuk menghindari interupsi pop-up sistem (seperti Chrome Data Breach Alert) serta memastikan environment pengetesan tetap bersih (clean state).
- Menggunakan Selenium Wait (Wait Until Element Is Visible) untuk menangani sinkronisasi antar halaman agar test lebih stabil (bukan menggunakan 'Sleep').
    