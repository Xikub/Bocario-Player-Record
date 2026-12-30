@echo off
REM Publish the Bocario player record to GitHub Pages.
REM Double-click this after the page has been regenerated.

cd /d "%~dp0"

echo.
echo Publishing player record...
echo.

git add -A

git diff --cached --quiet
if %errorlevel%==0 (
  echo Nothing has changed - nothing to publish.
  echo.
  pause
  exit /b 0
)

git commit -m "Update player record"

git push
if %errorlevel% neq 0 (
  echo.
  echo PUSH FAILED. See SETUP.md, section "If something breaks".
  echo.
  pause
  exit /b 1
)

echo.
echo Done. Live within a minute or so at:
echo   https://xikub.github.io/Bocario-Player-Record/
echo.
pause
