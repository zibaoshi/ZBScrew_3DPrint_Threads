#!/bin/bash
# 【紫宝石DIY】3D打印螺纹 - Mac 一键安装
# 官网：www.zibaoshi.com

popup() {
  if command -v osascript >/dev/null 2>&1; then
    local asc
    asc=$(printf '%s' "$3" | sed 's/|/\\n/g')
    osascript -e "display dialog \"$asc\" with title \"$1\" buttons {\"确定\"} default button 1 with icon $2" >/dev/null 2>&1 || true
  fi
}

HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$HOME/Library/Application Support/Autodesk/Webdeploy/production"
REL="Autodesk Fusion 360.app/Contents/Libraries/Applications/Fusion/Fusion/Server/Fusion/Configuration/ThreadData"

echo
echo "============================================"
echo "  【紫宝石DIY】3D打印螺纹 - Mac 一键安装"
echo "  官网：www.zibaoshi.com"
echo "============================================"
echo

if [ ! -f "$HERE/ZBScrew_3DPrint.xml" ]; then
  echo "[错误] 当前文件夹里找不到 ZBScrew_3DPrint.xml。"
  popup "【紫宝石DIY】安装失败" "caution" "当前文件夹里找不到 ZBScrew_3DPrint.xml。|请把脚本和 XML 放在同一个文件夹里再运行。|官网：www.zibaoshi.com"
  exit 1
fi

if [ ! -d "$ROOT" ]; then
  echo "[错误] 没找到 Fusion 360 的安装目录。"
  echo "请先安装 Fusion 360，并至少启动过一次，再运行本脚本。"
  popup "【紫宝石DIY】安装失败" "caution" "没找到 Fusion 360 的安装目录。|请先安装 Fusion 360 并至少启动过一次，再运行本脚本。|官网：www.zibaoshi.com"
  exit 1
fi

echo "正在安装【紫宝石DIY】3D打印螺纹..."
N=0
for d in "$ROOT"/*/; do
  DEST="$d$REL"
  if [ -d "$DEST" ]; then
    rm -f "$DEST"/ZBS*.xml
    cp -f "$HERE/ZBScrew_3DPrint.xml" "$DEST/ZBScrew_3DPrint.xml" && {
      echo "[完成] 已安装到：$d"
      N=$((N+1))
    }
  fi
done

echo
if [ "$N" -eq 0 ]; then
  echo "[提示] 没找到匹配的 Fusion 版本目录。"
  echo "请先启动一次 Fusion 360，再运行本脚本。"
  popup "【紫宝石DIY】安装失败" "caution" "没找到含 ThreadData 的 Fusion 版本目录。|请先启动一次 Fusion 360，再运行本脚本。|官网：www.zibaoshi.com"
else
  echo "[完成] 已安装到 $N 个 Fusion 版本目录。"
  echo "现在请完全退出并重启 Fusion 360，然后在螺纹类型下拉里找【紫宝石DIY】。"
  popup "【紫宝石DIY】安装成功" "note" "螺纹规格已装到 $N 个 Fusion 版本目录。|请完全退出并重启 Fusion 360，|在螺纹类型下拉里找【紫宝石DIY】。||注意：Fusion 更新后须重新运行本脚本，|这是软件机制，无法彻底解决。|官网：www.zibaoshi.com"
fi
echo
echo "更多教程见官网：www.zibaoshi.com"
echo
