@echo off
setlocal
chcp 65001 >nul
cd /d "%~dp0"

title 安全翻墙 - 启动

cls
echo ========================================
echo         安全翻墙 - 启动代理
echo ========================================
echo.

REM 检查配置文件是否存在
if not exist "%~dp0clash.meta\config.yaml" (
    echo [错误] 配置文件不存在！
    echo 请确保 clash.meta\config.yaml 文件存在
    pause
    exit /b 1
)

REM 检查 Clash.Meta 可执行文件
if not exist "%~dp0clash.meta\clash.meta-windows-386.exe" (
    echo [错误] Clash.Meta 可执行文件不存在！
    echo 请确保 clash.meta\clash.meta-windows-386.exe 文件存在
    pause
    exit /b 1
)

REM 可选：IP更新功能
echo 是否更新代理服务器IP？
echo [提示] 首次使用建议更新，之后可跳过
echo [提示] 3秒后自动选择更新，按 N 可跳过
echo.
choice /C YN /T 3 /D Y /M "Y-更新  N-跳过"
if errorlevel 2 goto startproxy
if errorlevel 1 goto updateip

:updateip
echo.
echo 请选择要更新的IP配置：
choice /C 1234567 /T 10 /D 7 /M "1-ip1  2-ip2  3-ip3  4-ip4  5-ip5  6-ip6  7-跳过"
if errorlevel 7 goto startproxy
if errorlevel 6 (
    if exist "%~dp0clash.meta\ip_Update\ip_6.bat" (
        call "%~dp0clash.meta\ip_Update\ip_6.bat"
    )
)
if errorlevel 5 (
    if exist "%~dp0clash.meta\ip_Update\ip_5.bat" (
        call "%~dp0clash.meta\ip_Update\ip_5.bat"
    )
)
if errorlevel 4 (
    if exist "%~dp0clash.meta\ip_Update\ip_4.bat" (
        call "%~dp0clash.meta\ip_Update\ip_4.bat"
    )
)
if errorlevel 3 (
    if exist "%~dp0clash.meta\ip_Update\ip_3.bat" (
        call "%~dp0clash.meta\ip_Update\ip_3.bat"
    )
)
if errorlevel 2 (
    if exist "%~dp0clash.meta\ip_Update\ip_2.bat" (
        call "%~dp0clash.meta\ip_Update\ip_2.bat"
    )
)
if errorlevel 1 (
    if exist "%~dp0clash.meta\ip_Update\ip_1.bat" (
        call "%~dp0clash.meta\ip_Update\ip_1.bat"
    )
)

:startproxy
echo.
echo [信息] 正在启动本地代理服务器...
start "" /D "%~dp0clash.meta" "%~dp0clash.meta\clash.meta-windows-386.exe" -d "%~dp0clash.meta"

REM 等待代理服务器启动
echo [信息] 等待代理服务器启动（3秒）...
timeout /t 1 /nobreak >nul
echo [信息] 剩余 2 秒...
timeout /t 1 /nobreak >nul
echo [信息] 剩余 1 秒...
timeout /t 1 /nobreak >nul

REM 设置独立的用户数据目录
set USER_DATA_DIR=%~dp0proxy-user-data

echo [信息] 正在启动浏览器（3秒后自动打开）...
timeout /t 1 /nobreak >nul
echo [信息] 剩余 2 秒...
timeout /t 1 /nobreak >nul
echo [信息] 剩余 1 秒...
timeout /t 1 /nobreak >nul
echo.

REM 检查浏览器是否存在
IF EXIST "%~dp0Browser\msedge.exe" (
    start "" "%~dp0Browser\msedge.exe" --user-data-dir="%USER_DATA_DIR%" --proxy-server=127.0.0.1:7890 --disable-background-networking --disable-sync --no-first-run
) ELSE (
    %SystemRoot%\System32\reg.exe query "HKLM\Software\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe" >nul 2>&1
    IF not errorlevel 1 (
        start "" msedge.exe --user-data-dir="%USER_DATA_DIR%" --proxy-server=127.0.0.1:7890 --disable-background-networking --disable-sync --no-first-run
    ) else (
        echo [错误] 未找到 Microsoft Edge 浏览器
        echo.
        echo 解决方法：
        echo 1. 安装 Microsoft Edge 浏览器
        echo 2. 或将 Edge 浏览器文件复制到 Browser\ 目录
        echo.
        pause
        exit /b 1
    )
)

echo.
echo ========================================
echo           代理已成功启动！
echo ========================================
echo.
echo 代理地址: 127.0.0.1:7890
echo 浏览器已配置为使用代理
echo 使用独立的用户数据目录，与正常浏览隔离
echo.
echo ⚠️  重要安全提示：
echo   1. 仅用于浏览，不要登录重要账户
echo   2. 不要进行金融交易或支付操作
echo   3. 不要传输敏感信息（密码、身份证等）
echo   4. 所有流量会经过第三方代理服务器
echo.
echo ========================================
echo.
echo 按任意键关闭此窗口（代理将继续运行）
pause >nul

