@echo off
cd /d "%~dp0"
py -3 -c "import sys" >nul 2>nul
if %errorlevel%==0 (
    py -3 watermark.py
    goto done
)
python -c "import sys" >nul 2>nul
if %errorlevel%==0 (
    python watermark.py
    goto done
)
echo Python 3 was not found. Install it from https://www.python.org/downloads/
:done
echo.
pause
