@echo off
setlocal EnableExtensions EnableDelayedExpansion
title 【紫宝石DIY】3D打印螺纹 一键卸载
chcp 936 >nul

echo.
echo ============================================
echo    【紫宝石DIY】3D打印螺纹 一键卸载
echo    官网：www.zibaoshi.com
echo ============================================
echo.

echo [1/2] 正在自动识别 Fusion 360 安装位置...

set "ICON="
for /f "tokens=1,2,*" %%A in ('reg query "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall" /s /v DisplayIcon 2^>nul ^| findstr /i "webdeploy"') do set "ICON=%%C"
if not defined ICON (
  for /f "tokens=1,2,*" %%A in ('reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall" /s /v DisplayIcon 2^>nul ^| findstr /i "webdeploy"') do set "ICON=%%C"
)

set "WEBROOT="
if defined ICON (
  for %%I in ("%ICON%") do set "D1=%%~dpI"
  for %%I in ("!D1!.") do set "D2=%%~dpI"
  for %%I in ("!D2!.") do set "D3=%%~dpI"
  if exist "!D3!production" set "WEBROOT=!D3!"
  if exist "!D3!Production" set "WEBROOT=!D3!"
)

if not defined WEBROOT (
  if exist "%LOCALAPPDATA%\Autodesk\webdeploy\production" set "WEBROOT=%LOCALAPPDATA%\Autodesk\webdeploy\"
)

if not defined WEBROOT (
  for %%D in (C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    if exist "%%D:\" (
      for /d %%U in ("%%D:\Users\*") do (
        if exist "%%U\AppData\Local\Autodesk\webdeploy\production" set "WEBROOT=%%U\AppData\Local\Autodesk\webdeploy\"
      )
    )
  )
)

if not defined WEBROOT (
  echo [错误] 没找到 Fusion 360 安装目录，无法卸载。
  echo 请先安装 Fusion 360 并至少启动过一次，再运行本脚本。
  echo.
  call :POPUP "【紫宝石DIY】卸载失败" "没找到 Fusion 360 安装目录，无法卸载。|请先安装 Fusion 360 并至少启动过一次。|官网：www.zibaoshi.com" "Error"
  pause
  exit /b 1
)

echo       找到：!WEBROOT!

echo [2/2] 删除所有版本目录里 ZBS 开头的螺纹规格 XML...
set "M=0"
for /d %%V in ("!WEBROOT!production\*") do (
  set "HIT=0"
  for %%F in ("%%V\Fusion\Server\Fusion\Configuration\ThreadData\ZBS*.xml") do (
    if exist "%%~fF" (
      del /q "%%~fF" >nul 2>&1
      set /a HIT+=1
    )
  )
  if !HIT! GTR 0 (
    echo       已从 %%V 删除 !HIT! 个 ZBS 规格文件
    set /a M+=1
  )
)
echo       共处理 !M! 个版本目录。

echo.
if !M! EQU 0 (
  echo [提示] 没有找到已安装的螺纹规格，可能之前没装过或已经删了。
  call :POPUP "【紫宝石DIY】卸载提示" "没有找到已安装的螺纹规格，|可能之前没装过或已经删了。|官网：www.zibaoshi.com" "Warning"
) else (
  echo 卸载完成！请重启 Fusion 360。
  echo 重启后螺纹下拉里的【紫宝石DIY】规格会消失。
  call :POPUP "【紫宝石DIY】卸载成功" "已从 !M! 个 Fusion 版本目录删除 ZBS 螺纹规格文件。|请重启 Fusion 360，|螺纹下拉里的【紫宝石DIY】类型会消失。|想重新安装：双击一键安装.bat|官网：www.zibaoshi.com" "Information"
)
echo 想重新安装：双击「【Windows电脑】一键安装.bat」
echo 更多教程：www.zibaoshi.com
echo.
pause
exit /b 0

:POPUP
powershell -NoProfile -ExecutionPolicy Bypass -Command "Add-Type -AssemblyName System.Windows.Forms; $m='%~2'; [System.Windows.Forms.MessageBox]::Show($m.Replace('|',[Environment]::NewLine),'%~1',0,'%~3') | Out-Null" >nul 2>&1
exit /b 0
