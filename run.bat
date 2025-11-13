@echo off
chcp 65001 > nul
echo ==========================================
echo    메뉴 추천 웹 앱 시작
echo ==========================================
echo.

cd /d %~dp0

echo [1/2] Flask 서버 시작 중...
echo.

REM 백그라운드로 Python 실행
start /B cmd /c "call conda activate k1 && python webapp.py"

echo [2/2] 서버 시작 대기 중...
timeout /t 3 /nobreak >nul

echo.
echo ✅ 브라우저를 여는 중...
echo.

REM 브라우저 열기
start http://localhost:5505

echo.
echo 📌 서버가 백그라운드에서 실행 중입니다.
echo 📌 브라우저 주소: http://localhost:5505
echo.
echo ⚠️  종료하려면: 작업 관리자에서 python.exe 프로세스를 종료하세요.
echo.
pause
