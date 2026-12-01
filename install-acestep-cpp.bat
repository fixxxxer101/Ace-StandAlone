@echo off
setlocal EnableExtensions
title ACE-Step CPP - one-click setup
set ROOT=%~dp0
set ROOT=%ROOT:~0,-1%
set BINBASE=https://www.serveurperso.com/temp/acestep.cpp-win64
set GHBASE=https://raw.githubusercontent.com/fixxxxer101/Ace-StandAlone/main
set HFBASE=https://huggingface.co/Serveurperso/ACE-Step-1.5-GGUF/resolve/main
set FAIL=
echo ============================================================
echo  ACE-Step CPP one-click setup
echo  Install folder: %ROOT%
echo  Downloads about 8 GB total. Finished files are kept,
echo  so you can run this again any time to resume or repair.
echo ============================================================
echo.
where curl >nul 2>nul
if errorlevel 1 goto nocurl
if not exist "%ROOT%" mkdir "%ROOT%"
if not exist "%ROOT%\build\Release" mkdir "%ROOT%\build\Release"
if not exist "%ROOT%\models" mkdir "%ROOT%\models"
if not exist "%ROOT%\adapters" mkdir "%ROOT%\adapters"
echo --- Program files ---
call :get "%BINBASE%/server.cmd" "%ROOT%\server.cmd"
call :get "%GHBASE%/start-ace-standalone.cmd" "%ROOT%\start-ace-standalone.cmd"
for %%F in (ace-server.exe ace-lm.exe ace-synth.exe ace-understand.exe mp3-codec.exe neural-codec.exe quantize.exe vulkan-shaders-gen.exe ggml.dll ggml-base.dll ggml-cuda.dll ggml-vulkan.dll ggml-cpu-alderlake.dll ggml-cpu-cannonlake.dll ggml-cpu-cascadelake.dll ggml-cpu-haswell.dll ggml-cpu-icelake.dll ggml-cpu-sandybridge.dll ggml-cpu-skylakex.dll ggml-cpu-sse42.dll ggml-cpu-x64.dll) do call :get "%BINBASE%/build/Release/%%F" "%ROOT%\build\Release\%%F"
echo --- Models - the big part, about 7.7 GB ---
call :get "%HFBASE%/acestep-5Hz-lm-4B-Q8_0.gguf" "%ROOT%\models\acestep-5Hz-lm-4B-Q8_0.gguf"
call :get "%HFBASE%/Qwen3-Embedding-0.6B-Q8_0.gguf" "%ROOT%\models\Qwen3-Embedding-0.6B-Q8_0.gguf"
call :get "%HFBASE%/acestep-v15-turbo-Q8_0.gguf" "%ROOT%\models\acestep-v15-turbo-Q8_0.gguf"
call :get "%HFBASE%/vae-BF16.gguf" "%ROOT%\models\vae-BF16.gguf"
echo --- Desktop shortcut ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "$w=New-Object -ComObject WScript.Shell; $s=$w.CreateShortcut([Environment]::GetFolderPath('Desktop') + '\ACE-Step CPP.lnk'); $s.TargetPath='%ROOT%\start-ace-standalone.cmd'; $s.WorkingDirectory='%ROOT%'; $s.Description='ACE-Step CPP - local AI music server'; $s.Save()"
if defined FAIL goto endbad
echo.
echo ============================================================
echo  DONE. ACE-Step CPP is installed.
echo  Double-click ACE-Step CPP on your desktop: it starts the
echo  server and opens http://localhost:8085 in your browser.
echo  Your ComfyUI LoRA files go in this folder:
echo  %ROOT%\adapters
echo ============================================================
goto finish
:endbad
echo.
echo Some downloads did not finish. Run this setup again:
echo finished files are kept and the rest will resume.
goto finish
:nocurl
echo.
echo curl.exe was not found on this PC. It ships with Windows 10
echo and 11, so something is off with the PATH. Nothing was installed.
:finish
echo.
pause
exit /b

:get
if exist "%~2" goto gotit
echo Downloading %~nx2 ...
curl -L --fail --retry 3 -C - -o "%~2.tmp" "%~1"
if errorlevel 1 goto getfail
move /y "%~2.tmp" "%~2" >nul
:gotit
set SZ=0
for %%S in ("%~2") do set SZ=%%~zS
if "%SZ%"=="0" goto getsmall
echo   ok: %~nx2
exit /b
:getfail
echo   FAILED: %~nx2
set FAIL=1
exit /b
:getsmall
echo   INCOMPLETE - zero bytes: %~nx2
del "%~2"
set FAIL=1
exit /b
