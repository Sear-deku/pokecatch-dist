#!/usr/bin/env bash
# Poke'Catch 实时攻略与模拟助手 — macOS / Linux 一键拉取与更新脚本
# 用法：
#   curl -fsSL https://cdn.jsdelivr.net/gh/Sear-deku/pokecatch-dist@main/install.sh | bash
# 可选参数：
#   --force          即使本地版本已最新也强制重新下载覆盖
#   --dir <路径>     指定安装目录（默认：$HOME/pokecatch-helper，也可用环境变量 POKECATCH_DIR）

set -euo pipefail

DIST_REPO="Sear-deku/pokecatch-dist"
TARGET_DIR="${POKECATCH_DIR:-$HOME/pokecatch-helper}"
FORCE=0
CUSTOM_BASE="${POKECATCH_DIST_BASE_URL:-}"

while [ "$#" -gt 0 ]; do
  case "$1" in
    --force) FORCE=1; shift ;;
    --dir)
      [ "$#" -ge 2 ] || { echo "❌ --dir 缺少目录参数" >&2; exit 1; }
      TARGET_DIR="$2"; shift 2 ;;
    -h|--help)
      echo "用法: $0 [--force] [--dir <目录>]"
      exit 0 ;;
    *)
      echo "❌ 未知参数: $1" >&2; exit 1 ;;
  esac
done

for cmd in curl unzip; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "❌ 缺少系统命令：$cmd，请先安装后重试。" >&2
    exit 1
  fi
done

sha256_file() {
  if command -v shasum >/dev/null 2>&1; then
    shasum -a 256 "$1" | awk '{print $1}'
  elif command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$1" | awk '{print $1}'
  else
    echo "❌ 缺少 shasum 或 sha256sum，无法校验安装包完整性。" >&2
    exit 1
  fi
}

curl_fetch() {
  local url="$1"
  local out="$2"
  local timeout="${3:-15}"
  if [ -n "$CUSTOM_BASE" ]; then
    curl -fsSL --max-time "$timeout" "$url" -o "$out"
  else
    curl -fsSL --proto '=https' --tlsv1.2 --max-time "$timeout" "$url" -o "$out"
  fi
}

json_str() {
  local file="$1"
  local key="$2"
  sed -nE "s/.*\"${key}\"[[:space:]]*:[[:space:]]*\"([^\"]+)\".*/\1/p" "$file" | head -n 1
}

# 防止误指向根目录或家目录本身
case "$TARGET_DIR" in
  ""|"/"|"$HOME"|"$HOME/")
    echo "❌ 安装目录不安全：$TARGET_DIR，请指定独立子目录（例如 \$HOME/pokecatch-helper）。" >&2
    exit 1 ;;
esac

TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/pokecatch-install.XXXXXX")"
cleanup() { rm -rf "$TMP_DIR"; }
trap cleanup EXIT

echo "🔎 正在获取 Poke'Catch 实时攻略助手最新版本信息..."

META_FILE="$TMP_DIR/version.json"
META_URLS=()
if [ -n "$CUSTOM_BASE" ]; then
  META_URLS+=("${CUSTOM_BASE%/}/version.json")
else
  META_URLS+=(
    "https://raw.githubusercontent.com/${DIST_REPO}/main/version.json"
    "https://cdn.jsdelivr.net/gh/${DIST_REPO}@main/version.json"
    "https://gcore.jsdelivr.net/gh/${DIST_REPO}@main/version.json"
    "https://fastly.jsdelivr.net/gh/${DIST_REPO}@main/version.json"
  )
fi

META_OK=0
for url in "${META_URLS[@]}"; do
  if curl_fetch "$url" "$META_FILE" 8 2>/dev/null; then
    VER_CAND="$(json_str "$META_FILE" "latestVersion")"
    SHA_CAND="$(json_str "$META_FILE" "zipSha256")"
    if printf '%s' "$VER_CAND" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$' && \
       printf '%s' "$SHA_CAND" | grep -Eq '^[0-9a-f]{64}$'; then
      VERSION="$VER_CAND"
      EXPECTED_SHA="$SHA_CAND"
      META_OK=1
      break
    fi
  fi
done

if [ "$META_OK" -ne 1 ]; then
  echo "❌ 无法获取有效的最新版本清单，请检查网络后重试。" >&2
  exit 1
fi

LOCAL_VER=""
if [ -f "$TARGET_DIR/manifest.json" ]; then
  LOCAL_VER="$(json_str "$TARGET_DIR/manifest.json" "version")"
fi

if [ "$FORCE" -ne 1 ] && [ -n "$LOCAL_VER" ] && [ "$LOCAL_VER" = "$VERSION" ]; then
  echo "✅ 当前已是最新版本 v${VERSION}！"
  echo "📁 扩展目录：${TARGET_DIR}"
  echo "（如需强制重新覆盖，可追加 --force）"
  exit 0
fi

# 二次核对版本标签上的 .sha256（若 GitHub 可直连）
if [ -z "$CUSTOM_BASE" ]; then
  TAG_SHA_FILE="$TMP_DIR/tag.sha256"
  if curl_fetch "https://raw.githubusercontent.com/${DIST_REPO}/v${VERSION}/dist/pokecatch-extension.zip.sha256" "$TAG_SHA_FILE" 5 2>/dev/null; then
    TAG_SHA="$(awk '{print $1}' "$TAG_SHA_FILE" | head -n 1)"
    if printf '%s' "$TAG_SHA" | grep -Eq '^[0-9a-f]{64}$' && [ "$TAG_SHA" != "$EXPECTED_SHA" ]; then
      echo "❌ 版本清单与发布标签摘要不一致，已中止安装。" >&2
      exit 1
    fi
  fi
fi

echo "⬇️  正在下载 v${VERSION} 安装包并校验 SHA-256..."
ZIP_FILE="$TMP_DIR/ext.zip"
ZIP_URLS=()
if [ -n "$CUSTOM_BASE" ]; then
  ZIP_URLS+=("${CUSTOM_BASE%/}/dist/pokecatch-extension.zip")
else
  ZIP_URLS+=(
    "https://cdn.jsdelivr.net/gh/${DIST_REPO}@v${VERSION}/dist/pokecatch-extension.zip"
    "https://gcore.jsdelivr.net/gh/${DIST_REPO}@v${VERSION}/dist/pokecatch-extension.zip"
    "https://fastly.jsdelivr.net/gh/${DIST_REPO}@v${VERSION}/dist/pokecatch-extension.zip"
    "https://github.com/${DIST_REPO}/releases/download/v${VERSION}/pokecatch-extension-v${VERSION}.zip"
  )
fi

ZIP_OK=0
for url in "${ZIP_URLS[@]}"; do
  rm -f "$ZIP_FILE"
  if curl_fetch "$url" "$ZIP_FILE" 25 2>/dev/null; then
    ACTUAL_SHA="$(sha256_file "$ZIP_FILE")"
    if [ "$ACTUAL_SHA" = "$EXPECTED_SHA" ]; then
      ZIP_OK=1
      break
    else
      echo "⚠️  镜像摘要不匹配，尝试下一个节点..." >&2
    fi
  fi
done

if [ "$ZIP_OK" -ne 1 ]; then
  echo "❌ 安装包下载或 SHA-256 校验失败，已保留原有目录未改动。" >&2
  exit 1
fi

STAGE_DIR="$TMP_DIR/stage"
mkdir -p "$STAGE_DIR"
unzip -q -o "$ZIP_FILE" -d "$STAGE_DIR"

if [ ! -f "$STAGE_DIR/manifest.json" ]; then
  echo "❌ 解压后缺少 manifest.json，已中止。" >&2
  exit 1
fi
STAGE_VER="$(json_str "$STAGE_DIR/manifest.json" "version")"
if [ "$STAGE_VER" != "$VERSION" ]; then
  echo "❌ 安装包内部版本（${STAGE_VER}）与目标版本（${VERSION}）不符，已中止。" >&2
  exit 1
fi
if [ -n "$(find "$STAGE_DIR" -type l 2>/dev/null | head -n 1)" ]; then
  echo "❌ 安装包包含非法符号链接，已中止。" >&2
  exit 1
fi

# 防止误覆盖用户放了其他文件的非空目录
if [ -e "$TARGET_DIR" ] && [ ! -d "$TARGET_DIR" ]; then
  echo "❌ 目标路径不是目录：$TARGET_DIR" >&2
  exit 1
fi
if [ -d "$TARGET_DIR" ] && [ ! -f "$TARGET_DIR/manifest.json" ] && [ -n "$(ls -A "$TARGET_DIR" 2>/dev/null)" ]; then
  echo "❌ 目标目录非空且不是本扩展目录：$TARGET_DIR（已停止以防误删你的文件）" >&2
  exit 1
fi

mkdir -p "$(dirname "$TARGET_DIR")"
BACKUP_DIR="${TARGET_DIR}.bak.$$"
if [ -d "$TARGET_DIR" ]; then
  mv "$TARGET_DIR" "$BACKUP_DIR"
fi
if mv "$STAGE_DIR" "$TARGET_DIR"; then
  rm -rf "$BACKUP_DIR"
else
  if [ -d "$BACKUP_DIR" ]; then mv "$BACKUP_DIR" "$TARGET_DIR" || true; fi
  echo "❌ 替换目录失败，已回滚原版本。" >&2
  exit 1
fi

echo ""
if [ -n "$LOCAL_VER" ]; then
  echo "🎉 已从 v${LOCAL_VER} 升级至 v${VERSION}！（SHA-256 校验通过）"
  echo "📁 扩展目录：${TARGET_DIR}"
  echo "👉 打开 Chrome（chrome://extensions）或 Edge（edge://extensions），在助手卡片上点一下「刷新 🔄」即可生效（战报与设置全部保留）。"
else
  echo "🎉 已拉取 Poke'Catch 实时攻略助手 v${VERSION}！（SHA-256 校验通过）"
  echo "📁 扩展目录：${TARGET_DIR}"
  echo ""
  echo "👉 首次加载步骤（只需做一次）："
  echo "   1. 打开 Chrome（chrome://extensions）或 Edge（edge://extensions）"
  echo "   2. 打开右上角「开发者模式」"
  echo "   3. 点击「加载已解压的扩展程序」，选择目录：${TARGET_DIR}"
  echo ""
  echo "🔄 以后有新版本时，再次运行同一条命令并在扩展页点「刷新 🔄」即可无损升级！"
fi
