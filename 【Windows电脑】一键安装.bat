@echo off
setlocal EnableExtensions EnableDelayedExpansion
title 【紫宝石DIY】3D打印螺纹 - 一键安装

set "ROOT=%LOCALAPPDATA%\Autodesk\webdeploy\Production"
set "REL=Fusion\Server\Fusion\Configuration\ThreadData"
set /a N=0

echo.
echo ============================================
echo    【紫宝石DIY】3D打印螺纹 - 一键安装
echo    官网：www.zibaoshi.com
echo ============================================
echo.

if not exist "%~dp0ZBScrew_3DPrint.xml" (
  echo [错误] 当前文件夹里找不到 ZBScrew_3DPrint.xml。
  call :POPUP "【紫宝石DIY】安装失败" "当前文件夹里找不到 ZBScrew_3DPrint.xml。|请把脚本和 XML 放在同一个文件夹里再运行。|官网：www.zibaoshi.com" "Error"
  pause
  exit /b 1
)

if not exist "%ROOT%" (
  echo [错误] 没找到 Fusion 360 的安装目录。
  echo 请先安装 Fusion 360，并至少启动过一次，再运行本脚本。
  echo.
  call :POPUP "【紫宝石DIY】安装失败" "没找到 Fusion 360 的安装目录。|请先安装 Fusion 360 并至少启动过一次，再运行本脚本。|官网：www.zibaoshi.com" "Error"
  pause
  exit /b 1
)

echo 正在安装【紫宝石DIY】3D打印螺纹...
for /d %%D in ("%ROOT%\*") do (
  if exist "%%D\%REL%" (
    rem 先清掉旧版遗留的 ZBS 开头配置文件
    del /q "%%D\%REL%\ZBS*.xml" >nul 2>&1
    copy /Y "%~dp0ZBScrew_3DPrint.xml" "%%D\%REL%\ZBScrew_3DPrint.xml" >nul 2>&1
    echo [完成] 已安装到：%%D
    set /a N+=1
  )
)

echo.
if !N! EQU 0 (
  echo [提示] 没找到匹配的 Fusion 版本目录。
  echo 请先启动一次 Fusion 360，再运行本脚本。
  call :POPUP "【紫宝石DIY】安装失败" "没找到含 ThreadData 的 Fusion 版本目录。|请先启动一次 Fusion 360，再运行本脚本。|官网：www.zibaoshi.com" "Error"
) else (
  echo [完成] 已安装到 !N! 个 Fusion 版本目录。
  echo 现在请完全退出并重启 Fusion 360，然后在螺纹类型下拉里找【紫宝石DIY】。
  call :POPUP "【紫宝石DIY】安装成功" "螺纹规格已装到 !N! 个 Fusion 版本目录。|请完全退出并重启 Fusion 360，|在螺纹类型下拉里找【紫宝石DIY】。||注意：Fusion 更新后须重新运行本脚本，|这是软件机制，无法彻底解决。|官网：www.zibaoshi.com" "Information"
)
echo.
echo 更多教程见官网：www.zibaoshi.com
echo.
pause
exit /b 0

:POPUP
powershell -NoProfile -ExecutionPolicy Bypass -Command "Add-Type -AssemblyName System.Windows.Forms; $m='%~2'; [System.Windows.Forms.MessageBox]::Show($m.Replace('|',[Environment]::NewLine),'%~1',0,'%~3') | Out-Null" >nul 2>&1
exit /b 0
