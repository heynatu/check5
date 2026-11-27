@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
cd /d "%~dp0"
echo.
echo ====================================================
echo   DREAMLAB - DAY DU MA NGUON LEN GITHUB
 echo ====================================================
echo.
echo Buoc 1: Tao repository GitHub PUBLIC va DE TRONG.
echo Goi y: https://github.com/new
 echo.
where git >nul 2>nul
if errorlevel 1 (
  echo [STOP] Ban can cai Git for Windows.
  pause
  exit /b 1
)
if not exist "%~dp0DreamLab-GitHub-Pages.bundle" (
  echo [STOP] Khong tim thay DreamLab-GitHub-Pages.bundle. Hay giai nen DAY DU bo upload.
  pause
  exit /b 1
)
echo.
set /p REPO_URL=Dan URL repository TRONG (VD https://github.com/heynatu/DreamLab.git): 
if "%REPO_URL%"=="" (
  echo [STOP] Can URL repository de tiep tuc.
  pause
  exit /b 1
)
if exist "%~dp0DreamLab-Upload\.git" (
  echo [STOP] Da co thu muc DreamLab-Upload. Hay doi ten/xoa neu ban chu dong muon bat dau lai.
  pause
  exit /b 1
)
git clone "%~dp0DreamLab-GitHub-Pages.bundle" "%~dp0DreamLab-Upload"
if errorlevel 1 (
  echo [STOP] Khong clone duoc bo ma nguon.
  pause
  exit /b 1
)
cd /d "%~dp0DreamLab-Upload"
git ls-files --error-unmatch index.html assets/app.js assets/style.css lib/curriculum.js .nojekyll >nul 2>nul
if errorlevel 1 (
  echo [STOP] Commit khong du cac file website. Dung lai!
  pause
  exit /b 1
)
git remote set-url origin "%REPO_URL%"
if errorlevel 1 (
  echo [STOP] Khong doi duoc Git remote.
  pause
  exit /b 1
)
git push -u origin main
if errorlevel 1 (
  echo [STOP] Push that bai. Neu repository da co commit cu, hay tao REPO MOI trong va chay lai.
  echo Khong dung force push neu ban chua sao luu lich su cu.
  pause
  exit /b 1
)
echo.
echo [SUCCESS] Da push TOAN BO DreamLab tu commit Git.
echo.
echo BUOC BAT BUOC DE CO LINK WEB:
echo GitHub Repository ^> Settings ^> Pages
 echo Source: Deploy from a branch
 echo Branch: main    Folder: /(root)    Save
 echo Sau do bam Visit site de lay link web cua ban.
echo.
pause
