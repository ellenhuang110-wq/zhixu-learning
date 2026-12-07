@echo off
chcp 936 >nul
title 知序 · 个人学习网站（本地预览）

set "PATH=C:\Program Files\nodejs;%PATH%"
cd /d "%~dp0"

echo ============================================
echo   知序 · 个人学习网站  (VitePress 1.6.4)
echo   地址: http://localhost:5173
echo ============================================
echo.

where npm >nul 2>nul
if errorlevel 1 (
  echo [错误] 没有找到 npm，请先安装 Node.js
  echo 预期路径: C:\Program Files\nodejs\npm.cmd
  echo.
  pause
  exit /b 1
)

netstat -ano | findstr ":5173" | findstr "LISTENING" >nul 2>nul
if %errorlevel%==0 (
  echo [提示] 5173 端口已在运行，直接打开浏览器
  start "" http://localhost:5173
  ping -n 3 127.0.0.1 >nul
  exit /b 0
)

if not exist "node_modules" (
  echo [提示] 首次运行，正在安装依赖，稍等几分钟...
  call npm install
)

echo [提示] 正在启动服务，约 8 秒后自动打开浏览器
echo [提示] 关闭本窗口或按 Ctrl+C 即可停止服务
echo.
start "" cmd /c "ping -n 9 127.0.0.1 >nul & start "" http://localhost:5173"
call npm run docs:dev

echo.
echo [提示] 服务已停止
pause
