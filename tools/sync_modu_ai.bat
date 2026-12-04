@echo off
chcp 65001 > nul
rem 모두의 AI 보고서: GitHub 저장소 -> C:\NETS.co.kr 폴더 동기화
set "REPO=C:\NETS.co.kr\_repo_VirusKim-NETS"
set "SUBDIR=PRJ_프로젝트\모니터링_Claude\DSN_분석설계\모두의_AI"
set "DEST=C:\NETS.co.kr\%SUBDIR%"
set "LOG=C:\NETS.co.kr\_repo_VirusKim-NETS_sync.log"

cd /d "%REPO%" || exit /b 1
echo [%date% %time%] git pull >> "%LOG%"
git pull --ff-only >> "%LOG%" 2>&1
if not exist "%DEST%" mkdir "%DEST%"
robocopy "%REPO%\%SUBDIR%" "%DEST%" *.md /NP /NJH /NJS >> "%LOG%"
if %ERRORLEVEL% GEQ 8 (echo [%date% %time%] robocopy 실패 >> "%LOG%" & exit /b 1)
echo [%date% %time%] 완료 >> "%LOG%"
exit /b 0
