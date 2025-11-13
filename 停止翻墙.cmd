@echo off
setlocal
chcp 65001 >nul
cd /d "%~dp0"

title 安全翻墙 - 停止

echo ========================================
echo         安全翻墙 - 停止代理
echo ========================================
echo.

echo [信息] 正在停止 Clash.Meta 代理服务...

REM 查找并结束 Clash.Meta 进程
taskkill /F /IM clash.meta-windows-386.exe >nul 2>&1

if errorlevel 1 (
    echo [提示] 未找到运行中的代理进程
) else (
    echo [成功] 代理服务已停止
)

echo.
echo [信息] 正在关闭使用代理的浏览器窗口...
echo [提示] 如果浏览器仍在运行，请手动关闭

echo.
echo ========================================
echo 代理服务已停止
echo ========================================
echo.
pause

