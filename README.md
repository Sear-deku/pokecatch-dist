# Poke'Catch Companion & Simulator — Poke'Catch 实时攻略与模拟助手 (v3.2.3)

> **宝组急冻鸟的献礼**｜专为 [pokecatch-online.app](https://pokecatch-online.app) 打造的纯本地中英双语攻略与配队助手（100% local bilingual helper for **Poke'Catch Online / PokeCatch**）。不改游戏数值、不上传任何存档。详见 [主页](https://sear-deku.github.io/pokecatch-dist/) · [隐私政策](https://sear-deku.github.io/pokecatch-dist/privacy.html)。
>
> 本仓库仅提供编译后的发布产物与一键安装工具；最新版本：**v3.2.3**（零登录直连反馈网关、能量方块双刀智能免洗与推荐讨厌文案、Boss 6人实战贡献占比、周二传说Mega借1只好友、移除zh_TW语言包）。

---

## 💻 电脑端（Chrome / Edge）一键安装与自动更新

### 方式 A：官方扩展商店（推荐 · 自动后台更新）
- **Chrome Web Store**：<https://chromewebstore.google.com/detail/palpjogoneklmfdjncddkpliihohkkpj>
- **Microsoft Edge Add-ons**：<https://microsoftedge.microsoft.com/addons/detail/mbccaaikodijjaacnnljbgdmpfbahpip>

### 方式 B：一键拉取最新版到本地（无需商店审核，Chrome / Edge 通用）

#### macOS / Linux（打开「终端」粘贴回车）
```bash
curl -fsSL https://cdn.jsdelivr.net/gh/Sear-deku/pokecatch-dist@main/install.sh | bash
```

#### Windows（打开「PowerShell」粘贴回车）
```powershell
irm https://cdn.jsdelivr.net/gh/Sear-deku/pokecatch-dist@main/install.ps1 | iex
```

**使用说明（全程自动校验 SHA-256，绝不丢战报与设置）**：
1. **首次使用**：运行后会自动把最新版扩展解压到固定目录（macOS/Linux 为 `~/pokecatch-helper`，Windows 为 `%USERPROFILE%\pokecatch-helper`）。打开 `chrome://extensions` 或 `edge://extensions` → 开启右上角「**开发者模式**」→ 点「**加载已解压的扩展程序**」→ 选择该目录即可。
2. **以后更新**：再次运行同一条命令，然后去扩展管理页点一下「**刷新 🔄**」即完成无损升级。

### 方式 C：手动下载压缩包
- 直接下载最新 ZIP：[pokecatch-extension-latest.zip](https://github.com/Sear-deku/pokecatch-dist/releases/latest/download/pokecatch-extension-latest.zip)（全部版本见 [Releases](https://github.com/Sear-deku/pokecatch-dist/releases/latest)）
- 当前版本 `v3.2.3` SHA-256：`aa75eb98aa9bf150df792db581f4e6afcfe510451fd66bc9ba547ad9221f528b`

---

## 📱 手机端（iPhone Safari / 安卓浏览器）

### 1. 零安装书签启动器（推荐）
在手机浏览器打开 `pokecatch-online.app` 随便收藏一个书签，把书签网址整段替换为下面这行代码，玩游戏时点一下书签即可呼出助手：

```text
javascript:(function(){if(location.origin!=="https://pokecatch-online.app")return;if(window.__POKECATCH_MOBILE_HOST__){if(true)window.__POKECATCH_MOBILE_HOST__.openDrawer();return}var h=["https://cdn.jsdelivr.net/gh/Sear-deku/pokecatch-dist@v","https://gcore.jsdelivr.net/gh/Sear-deku/pokecatch-dist@v","https://fastly.jsdelivr.net/gh/Sear-deku/pokecatch-dist@v"],i=0;(function next(){var s=document.createElement("script");if(i===h.length||!("integrity" in s)){delete window.__POKECATCH_BOOKMARKLET_LAUNCH__;delete window.__POKECATCH_LAUNCH_KIND__;const GAME_LANG_KEY = "pokecatch.lang";function readLanguage(key) {try { return localStorage.getItem(key) || ""; } catch { return ""; }}function resolveLanguage(manual, gameLang) {if (manual === "zh" || manual === "en") return manual;let locale = typeof gameLang === "string" ? gameLang.trim() : "";if (!locale) {try { locale = globalThis.chrome?.i18n?.getUILanguage?.(); } catch {}if (!(globalThis.process?.versions?.node && !globalThis.document)) {locale ||= globalThis.navigator?.language || globalThis.navigator?.languages?.[0];}}return !locale || /^zh/i.test(locale) ? "zh" : "en";}alert(resolveLanguage(readLanguage("pc_helper_lang_v1"),readLanguage(GAME_LANG_KEY))==="en"?"Could not load or verify the helper. Update the launcher.":"助手加载或校验失败，请更新启动器");return}s.crossOrigin="anonymous";s.integrity="sha384-4SM42lUqQNBEuVwX7YUnNwiHCo+LUPJdayMuPFT/z4vUEfSylbklKcXV5acqR68Z";s.src=h[i++]+"3.2.3/mobile/pokecatch-helper.bundle.js";s.onerror=function(){s.remove();next()};window.__POKECATCH_BOOKMARKLET_LAUNCH__=true;window.__POKECATCH_LAUNCH_KIND__="bookmarklet";(document.head||document.documentElement).appendChild(s)})()})();
```

### 2. 油猴脚本（刷新页面自动常驻顶栏精灵球按钮）
- 脚本直链：`https://raw.githubusercontent.com/Sear-deku/pokecatch-dist/v3.2.3/mobile/pokecatch-helper.user.js`
- 详细说明见 [mobile/README.md](mobile/README.md)
