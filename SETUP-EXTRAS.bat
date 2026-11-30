@echo off
title OpenCode Installation Guide - one-time extras setup
cd /d "%~dp0"
echo.
echo  ============================================================
echo   OpenCode one-time EXTRAS setup
echo  ============================================================
echo.
echo  This installs the optional extras behind the OpenCode app:
echo    - Node.js
echo    - the memory plugin
echo    - Java 25
echo    - Ghidra 12.2
echo    - REA (reverse-engineering tools)
echo.
echo  You only do this ONCE. After that, use the OpenCode app
echo  the normal way. You do not type commands.
echo.
echo  Just wait. Do not close the black window.
echo  A window may ask permission - click YES.
echo  The big download can take a few minutes.
echo.
pause
powershell -ExecutionPolicy Bypass -File "%~dp0install.ps1"
echo.
echo  ------------------------------------------------------------
echo  Extras setup finished. You can close this window.
echo.
echo  IMPORTANT: The easiest next step is to RESTART THE PC.
echo  That reloads everything cleanly. If you would rather not,
echo  close OpenCode completely and open it again. The new tools
echo  only load on a fresh start.
echo  ------------------------------------------------------------
echo.
pause
