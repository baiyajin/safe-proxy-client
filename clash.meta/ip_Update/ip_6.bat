@echo off
setlocal
chcp 936 >nul
cd /d "%~dp0"
Title ip2�ƶ˸��� clash ��������
..\..\..\wget.exe -t 2 --no-check-certificate https://www.gitlabip.xyz/Alvin9999/PAC/refs/heads/master/backup/img/1/2/ipp/clash.meta2/6/config.yaml

if exist config.yaml goto startcopy

..\..\..\wget.exe -t 2 --no-check-certificate https://fastly.jsdelivr.net/gh/Alvin9999/PAC@latest/backup/img/1/2/ipp/clash.meta2/6/config.yaml

if exist config.yaml goto startcopy

echo ip����ʧ�ܣ�����������ip����


pause
exit
:startcopy

del "..\config.yaml_backup"
ren "..\config.yaml"  config.yaml_backup
copy /y "%~dp0config.yaml" ..\config.yaml
del "%~dp0config.yaml"
ECHO.&ECHO.�Ѹ����������clash.meta����,�밴�س�����ո���������� &PAUSE >NUL 2>NUL
exit