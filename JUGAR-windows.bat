@echo off
setlocal
cd /d "%~dp0"
set "GAME=file:///%CD:\=/%/index.html"
set "FLAGS=--app=%GAME% --user-data-dir=%TEMP%\ProjectChampionProfile --autoplay-policy=no-user-gesture-required --window-size=1280,760 --no-first-run --no-default-browser-check"
for %%P in ("%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" "%ProgramFiles%\Google\Chrome\Application\chrome.exe" "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" "%LocalAppData%\Google\Chrome\Application\chrome.exe" "%ProgramFiles%\BraveSoftware\Brave-Browser\Application\brave.exe") do (
  if exist %%P (start "" %%P %FLAGS% & exit /b)
)
echo No se encontro Microsoft Edge ni Google Chrome.
echo Instala uno de los dos y vuelve a abrir este archivo.
pause
