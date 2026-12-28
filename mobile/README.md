# Poke'Catch 实时攻略助手 · 手机端零安装与油猴使用指南 (v3.2.0)

同一套功能，**iPhone / 安卓 / 电脑全平台通吃**，全部实时读取你当前游戏页存档，启动器会验证安装时固定的版本，并根据 GitHub 发布清单检查新版。若验证失败，保留当前版本或停止加载。

---

## 方式一：零安装书签启动器（推荐 · iPhone Safari / 手机 Chrome / 手机 Edge 通用）

**不装任何 App、不装任何插件**，请用可信发布页提供的整行内容替换旧书签：

1. 在手机浏览器打开 [pokecatch-online.app](https://pokecatch-online.app)，随便收藏当前页面为书签，名称改为 **「PokeCatch 助手」**。
2. 打开浏览器书签列表，**编辑**刚刚保存的书签，把「网址 / URL」整段替换为下面这一行代码并保存：

```text
javascript:(function(){if(location.origin!=="https://pokecatch-online.app")return;if(window.__POKECATCH_MOBILE_HOST__){if(true)window.__POKECATCH_MOBILE_HOST__.openDrawer();return}var h=["https://cdn.jsdelivr.net/gh/Sear-deku/pokecatch-dist@v","https://gcore.jsdelivr.net/gh/Sear-deku/pokecatch-dist@v","https://fastly.jsdelivr.net/gh/Sear-deku/pokecatch-dist@v"],i=0;(function next(){var s=document.createElement("script");if(i===h.length||!("integrity" in s)){delete window.__POKECATCH_BOOKMARKLET_LAUNCH__;delete window.__POKECATCH_LAUNCH_KIND__;const GAME_LANG_KEY = "pokecatch.lang";function readLanguage(key) {try { return localStorage.getItem(key) || ""; } catch { return ""; }}function resolveLanguage(manual, gameLang) {if (manual === "zh" || manual === "en") return manual;let locale = typeof gameLang === "string" ? gameLang.trim() : "";if (!locale) {try { locale = globalThis.chrome?.i18n?.getUILanguage?.(); } catch {}if (!(globalThis.process?.versions?.node && !globalThis.document)) {locale ||= globalThis.navigator?.language || globalThis.navigator?.languages?.[0];}}return !locale || /^zh/i.test(locale) ? "zh" : "en";}alert(resolveLanguage(readLanguage("pc_helper_lang_v1"),readLanguage(GAME_LANG_KEY))==="en"?"Could not load or verify the helper. Update the launcher.":"助手加载或校验失败，请更新启动器");return}s.crossOrigin="anonymous";s.integrity="sha384-uRmddZlRuoXJvDM9AEKXVG5R/IcdbFIaeL//Zf430d57/t0L0Mt/22aSudyQTMBf";s.src=h[i++]+"3.2.0/mobile/pokecatch-helper.bundle.js";s.onerror=function(){s.remove();next()};window.__POKECATCH_BOOKMARKLET_LAUNCH__=true;window.__POKECATCH_LAUNCH_KIND__="bookmarklet";(document.head||document.documentElement).appendChild(s)})()})();
```

3. 以后玩游戏时，点一下地址栏/书签里的 **「PokeCatch 助手」**，页面就会直接弹出竖屏适配的助手抽屉（不刷新游戏页期间可随时点顶栏的精灵球按钮收起/展开）。

---

## 方式二：油猴脚本版（刷新页面也自动常驻顶栏按钮）

适合希望每次打开游戏自动在顶栏显示「攻略助手」精灵球按钮的用户：

- **脚本直链**：`https://raw.githubusercontent.com/Sear-deku/pokecatch-dist/v3.2.0/mobile/pokecatch-helper.user.js`
- **安卓 Via / X 浏览器 / Alook**：浏览器自带脚本引擎，直接打开上面链接或在设置 → 脚本里导入即可。
- **iPhone / iPad Safari**：在 App Store 免费下载开源工具 **Userscripts**，在 Safari 扩展中开启后导入上面链接即可。
- **安卓 / 电脑 Tampermonkey（篡改猴）**：打开上面链接直接点安装即可。

---

## 方式三：电脑端扩展商店（推荐电脑玩家）

- **Microsoft Edge 扩展商店**（一键安装 + 后台静默更新）：<https://microsoftedge.microsoft.com/addons/detail/mbccaaikodijjaacnnljbgdmpfbahpip>
