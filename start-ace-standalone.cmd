@echo off
title ACE-Step CPP server
cd /d %~dp0
set PATH=%~dp0build\Release;%PATH%
start "" /min cmd /c "timeout /t 5 /nobreak >nul & start http://localhost:8085"
"%~dp0build\Release\ace-server.exe" --host 0.0.0.0 --port 8085 --models "%~dp0models" --adapters "%~dp0adapters" --max-batch 1
pause
