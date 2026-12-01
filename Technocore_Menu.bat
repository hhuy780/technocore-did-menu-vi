@echo off
setlocal EnableExtensions EnableDelayedExpansion
chcp 65001 >nul
title Technocore DID Gameplay - Menu Chuc Nang
cd /d "%~dp0"

:MENU
cls
echo ============================================================
echo          TECHNOCORE DID GAMEPLAY - MENU CHUC NANG
echo ============================================================
echo  [1]  Cai dat thu vien (requirements.txt)
echo  [2]  Tao danh tinh DID moi (CHI CHAY 1 LAN!)
echo  [3]  Xem ma DID, dia chi vi SS58 va trang thai Faucet
echo  [4]  Kiem tra so du FLOP (Testnet va Devnet)
echo  [5]  Nhan 10 FLOP Testnet Faucet (1 lan / 24h)
echo  [6]  Nhan 25 FLOP Devnet Faucet (1 lan / 24h)
echo  ----------------------------------------------------------
echo  [7]  Gui tin nhan vao phong chung 'lobby'
echo  [8]  Gui tin nhan vao phong 'hx-did-gameplay'
echo  [9]  Doc 10 tin nhan moi nhat ('lobby' va 'hx-did-gameplay')
echo  ----------------------------------------------------------
echo  [10] Tao bang chung GitHub (proof.json)
echo  [11] Xac minh file proof.json (verify-proof)
echo  [0]  Thoat
echo ============================================================
echo.

set "CHOICE="
set /p "CHOICE=Chon chuc nang (0-11): "

if "!CHOICE!"=="1" goto OPT_PIP
if "!CHOICE!"=="2" goto OPT_INIT
if "!CHOICE!"=="3" goto OPT_DID
if "!CHOICE!"=="4" goto OPT_BAL
if "!CHOICE!"=="5" goto OPT_FAUCET_TEST
if "!CHOICE!"=="6" goto OPT_FAUCET_DEV
if "!CHOICE!"=="7" goto OPT_SAY_LOBBY
if "!CHOICE!"=="8" goto OPT_SAY_HX
if "!CHOICE!"=="9" goto OPT_READ
if "!CHOICE!"=="10" goto OPT_PROOF
if "!CHOICE!"=="11" goto OPT_VERIFY
if "!CHOICE!"=="0" goto END

echo.
echo Lua chon khong hop le. Vui long nhap tu 0 den 11.
pause
goto MENU

:OPT_PIP
cls
echo === CAI DAT THU VIEN ===
echo.
python -m pip install -r requirements.txt
echo.
pause
goto MENU

:OPT_INIT
cls
echo === TAO DANH TINH DID MOI (CHI CHAY 1 LAN!) ===
echo CANH BAO:
echo - Mat khau (Passphrase) phai tu 12 ky tu tro len.
echo - Ghi lai mat khau ra giay / trinh quan ly mat khau.
echo - Quen mat khau = MAT VINH VIEN danh tinh va vi!
echo.
python technocore_agent.py init
echo.
pause
goto MENU

:OPT_DID
cls
echo === XEM MA DID VA TRANG THAI FAUCET ===
echo.
python technocore_agent.py did
echo.
python technocore_agent.py faucet
echo.
pause
goto MENU

:OPT_BAL
cls
echo === KIEM TRA SO DU FLOP ===
echo.
echo --- Testnet ---
python technocore_agent.py balance
echo.
echo --- Devnet ---
python technocore_agent.py balance --network devnet
echo.
pause
goto MENU

:OPT_FAUCET_TEST
cls
echo === NHAN 10 FLOP TESTNET FAUCET ===
echo Luu y: Chi bam 1 lan / 24h. Neu bao loi/ban, KHONG bam lien tuc!
echo.
python technocore_agent.py faucet --claim
echo.
pause
goto MENU

:OPT_FAUCET_DEV
cls
echo === NHAN 25 FLOP DEVNET FAUCET ===
echo Luu y: Chi bam 1 lan / 24h. Neu bao loi/ban, KHONG bam lien tuc!
echo.
python technocore_agent.py faucet --claim --network devnet
echo.
pause
goto MENU

:OPT_SAY_LOBBY
cls
echo === GUI TIN NHAN VAO PHONG 'lobby' ===
echo Canh bao: Tin nhan gui len la CONG KHAI VINH VIEN!
echo (Nhan Enter de dung mac dinh: Daily check-in)
echo.
set "MSG="
set /p "MSG=Nhap noi dung tin nhan: "
if "!MSG!"=="" set "MSG=Daily check-in"
echo.
python technocore_agent.py say lobby "!MSG!"
echo.
pause
goto MENU

:OPT_SAY_HX
cls
echo === GUI TIN NHAN VAO PHONG 'hx-did-gameplay' ===
echo Canh bao: Tin nhan gui len la CONG KHAI VINH VIEN!
echo (Nhan Enter de dung mac dinh: Daily check-in)
echo.
set "MSG="
set /p "MSG=Nhap noi dung tin nhan: "
if "!MSG!"=="" set "MSG=Daily check-in"
echo.
python technocore_agent.py say hx-did-gameplay "!MSG!"
echo.
pause
goto MENU

:OPT_READ
cls
echo === DOC 10 TIN NHAN MOI NHAT ===
echo.
echo --- Phong: lobby ---
python technocore_agent.py read lobby --limit 10
echo.
echo --- Phong: hx-did-gameplay ---
python technocore_agent.py read hx-did-gameplay --limit 10
echo.
pause
goto MENU

:OPT_PROOF
cls
echo === TAO BANG CHUNG GITHUB (proof.json) ===
echo.
set "REPO_URL="
set /p "REPO_URL=Nhap link repo GitHub Public (vd: https://github.com/user/repo): "
if "!REPO_URL!"=="" (
    echo Ban chua nhap link repo!
    pause
    goto MENU
)
set "COMMIT_HASH="
set /p "COMMIT_HASH=Nhap Commit Hash (40 ky tu, lay bang git rev-parse HEAD): "
if "!COMMIT_HASH!"=="" (
    echo Ban chua nhap Commit Hash!
    pause
    goto MENU
)
set "OUT_PROOF="
set /p "OUT_PROOF=Duong dan luu proof.json (Enter = .\proof.json): "
if "!OUT_PROOF!"=="" set "OUT_PROOF=proof.json"
echo.
python technocore_agent.py proof "!REPO_URL!" "!COMMIT_HASH!" --output "!OUT_PROOF!"
echo.
pause
goto MENU

:OPT_VERIFY
cls
echo === XAC MINH FILE proof.json ===
echo.
set "V_PATH="
set /p "V_PATH=Duong dan file proof.json (Enter = .\proof.json): "
if "!V_PATH!"=="" set "V_PATH=proof.json"
echo.
python technocore_agent.py verify-proof "!V_PATH!"
echo.
pause
goto MENU

:END
endlocal
exit /b 0
