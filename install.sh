#!/bin/sh
# dun 改版一键安装：下载对应架构的二进制，然后打开菜单。sh、bash 都能跑，没有 curl 就用 wget
# 改版仓库：byqf-cs/dun（原版为 byJoey/dun）。默认装最新版；装指定版本：DUN_VERSION=V1.0 bash <(...)
set -e
[ "$(id -u)" = 0 ] || { echo "请用 root 运行"; exit 1; }
case "$(uname -m)" in
    x86_64|amd64) arch=amd64 ;;
    aarch64|arm64) arch=arm64 ;;
    *) echo "暂不支持 $(uname -m)"; exit 1 ;;
esac
if [ -n "$DUN_VERSION" ]; then
    url="https://github.com/byqf-cs/dun/releases/download/$DUN_VERSION/dun-linux-$arch"
else
    url="https://github.com/byqf-cs/dun/releases/latest/download/dun-linux-$arch"
fi
echo "下载 dun 改版 ($arch)"
mkdir -p /usr/local/bin
if command -v curl >/dev/null 2>&1; then
    curl -fL --progress-bar "$url" -o /usr/local/bin/dun.new
elif command -v wget >/dev/null 2>&1; then
    wget -O /usr/local/bin/dun.new "$url"
else
    echo "需要 curl 或 wget，先装一个，比如 apk add curl"
    exit 1
fi
chmod +x /usr/local/bin/dun.new
mv -f /usr/local/bin/dun.new /usr/local/bin/dun
exec /usr/local/bin/dun "$@" </dev/tty
