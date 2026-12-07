#!/bin/bash
# 【紫宝石DIY】3D打印螺纹 - Mac 一键卸载
# 官网：www.zibaoshi.com

popup() {
  if command -v osascript >/dev/null 2>&1; then
    local asc
    asc=$(printf '%s' "$3" | sed 's/|/\\n/g')
    osascript -e "display dialog \"$asc\" with title \"$1\" buttons {\"确定\"} default button 1 with icon $2" >/dev/null 2>&1 || true
  fi
}

ROOT="$HOME/Library/Application Support/Autodesk/Webdeploy/production"
REL="Autodesk Fusion 360.app/Contents/Libraries/Applications/Fusion/Fusion/Server/Fusion/Configuration/ThreadData"

echo
echo "============================================"
echo "  【紫宝石DIY】3D打印螺纹 - Mac 一键卸载"
echo "  官网：www.zibaoshi.com"
echo "============================================"
echo

if [ ! -d "$ROOT" ]; then
  echo "[错误] 没找到 Fusion 360 的安装目录，无法卸载。"
  popup "【紫宝石DIY】卸载失败" "caution" "没找到 Fusion 360 的安装目录，无法卸载。|官网：www.zibaoshi.com"
  exit 1
fi

N=0
for d in "$ROOT"/*/; do
  DEST="$d$REL"
  HIT=0
  for f in "$DEST"/ZBS*.xml; do
    if [ -f "$f" ]; then
      rm -f "$f" && echo "[完成] 已删除：$f" && HIT=$((HIT+1))
    fi
  done
  if [ "$HIT" -gt 0 ]; then N=$((N+1)); fi
done

echo
if [ "$N" -eq 0 ]; then
  echo "[提示] 没有找到已安装的螺纹规格，可能之前没装过或已经删了。"
  popup "【紫宝石DIY】卸载提示" "caution" "没有找到已安装的螺纹规格，|可能之前没装过或已经删了。|官网：www.zibaoshi.com"
else
  echo "[完成] 共从 $N 个版本目录删除 ZBS 螺纹规格文件。"
  echo "请重启 Fusion 360，螺纹下拉里的【紫宝石DIY】类型会消失。"
  popup "【紫宝石DIY】卸载成功" "note" "已从 $N 个 Fusion 版本目录删除 ZBS 螺纹规格文件。|请重启 Fusion 360，|螺纹下拉里的【紫宝石DIY】类型会消失。|官网：www.zibaoshi.com"
fi
echo
echo "想重新安装：运行「【MAC电脑】一键安装.sh」"
echo "更多教程见官网：www.zibaoshi.com"
echo
read -r -p "按回车键退出..." _
