@echo off
ping 127.0.0.1 -n 20 >nul

start "" "C:\Program Files\Clash Verge\Clash Verge.exe"

set /a count=0
:wait_tun
ping 127.0.0.1 -n 2 >nul
ipconfig | findstr /i "Mihomo" >nul
if %errorlevel%==0 goto launch_apps

set /a count+=1
if %count% geq 30 exit
goto wait_tun

:launch_apps
start "" "%LOCALAPPDATA%\Programs\antigravity\Antigravity.exe"
start "" "%LOCALAPPDATA%\Microsoft\WindowsApps\chatgpt-desktop.exe"
exit