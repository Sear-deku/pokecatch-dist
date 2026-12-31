# Poke'Catch Companion & Simulator — Poke'Catch 实时攻略与模拟助手 (v3.4.0)

> **宝组急冻鸟的献礼**｜专为 [pokecatch-online.app](https://pokecatch-online.app) 打造的纯本地中英双语攻略与配队助手（100% local bilingual helper for **Poké'Catch / Poke'Catch Online / PokeCatch**）。不改游戏数值、不上传任何存档。详见 [主页](https://sear-deku.github.io/pokecatch-dist/) · [隐私政策](https://sear-deku.github.io/pokecatch-dist/privacy.html)。
>
> 本仓库仅提供编译后的发布产物与一键安装工具；最新版本：**v3.4.0**（新增游戏内悬浮糖果指示卡（R5 满阶缺口评估、最小亏损一键最优喂养、后台经验自动同步与全链路防误喂）；同步线上 v0.6.401 全图鉴数值平衡与战斗机制（阿尔宙斯 R5 共享加成与 721 异色、世界首领二阶段三形态、周二 Mega 持有校验、培育屋异色百变怪、动态血量/异常选招）与地下通道提速）。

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
- 当前版本 `v3.4.0` SHA-256：`db749bd66d0a44239ba045c346b97aa9663e530a5b1358fd1d903f5ea9e4cd14`

---

## 📱 手机端（iPhone Safari / 安卓浏览器）

### 1. 零安装书签启动器（推荐）
在手机浏览器打开 `pokecatch-online.app` 随便收藏一个书签，把书签网址整段替换为下面这行代码，玩游戏时点一下书签即可呼出助手：

```text
javascript:(function(){if(location.origin!=="https://pokecatch-online.app")return;var O="https://sear-deku.github.io",U="https://sear-deku.github.io/pokecatch-dist/mobile/",G=function(k){try{return localStorage.getItem(k)}catch(e){return null}},lang=function(){var m=G("pc_helper_lang_v1"),g=G("pokecatch.lang")||"",l=(m==="zh"||m==="en")?m:(g.trim()||(navigator.language||""));return !l||/^zh/i.test(l)?"zh":"en";},N=(function(){try{var b=new Uint8Array(12);crypto.getRandomValues(b);return Array.from(b,function(x){return x.toString(36).padStart(2,"0")}).join("").slice(0,20);}catch(e){return Math.random().toString(36).slice(2)+Date.now().toString(36);}})(),R=function(){return {v:1,saveRaw:G("gachamon-save-v1"),dayRaw:G("pokecatch.dayfile"),wbRaw:G("pc-wb-snap"),friendsRaw:G("pc_helper_friend_lends_v1"),gameLang:G("pokecatch.lang")||"",readAt:Date.now()};},rmPill=function(){var p=document.getElementById("pc-m-launch-pill");if(p)p.remove()},S=window.__POKECATCH_COMPANION_BRIDGE__;if(!S){S=window.__POKECATCH_COMPANION_BRIDGE__={nonces:{},order:[],win:null,sid:Date.now()+"-"+Math.random().toString(36).slice(2),startedAt:Date.now(),seq:0};window.addEventListener("message",function(e){if(e.origin!==O||!e.source||!e.data)return;var d=e.data;if((d.type==="PC_MOBILE_READY"||d.type==="PC_MOBILE_SYNC_REQ")&&typeof d.nonce==="string"&&S.nonces[d.nonce]){rmPill();S.win=e.source;var st=R();st.sessionId=S.sid;st.sessionStartedAt=S.startedAt;st.seq=++S.seq;try{e.source.postMessage({type:"PC_MOBILE_STATE",nonce:d.nonce,payload:st},O)}catch(err){}}});}S.nonces[N]=1;S.order.push(N);while(S.order.length>5){delete S.nonces[S.order.shift()]}var targetUrl=U+String.fromCharCode(35)+"n="+N,w=null;try{w=window.open(targetUrl,"pokecatch_helper_mobile")}catch(e){}if(w){rmPill();S.win=w;try{w.focus()}catch(e){}var st=R();st.sessionId=S.sid;st.sessionStartedAt=S.startedAt;st.seq=++S.seq;try{w.postMessage({type:"PC_MOBILE_STATE",nonce:N,payload:st},O)}catch(e){}}else{rmPill();var en=lang()==="en",d=document.createElement("div"),a=document.createElement("a"),x=document.createElement("button");d.id="pc-m-launch-pill";d.style.cssText="position:fixed;left:16px;right:16px;max-width:340px;margin:0 auto;bottom:calc(20px + env(safe-area-inset-bottom,0px));z-index:2147483647;display:flex;align-items:center;justify-content:center;gap:10px;padding:10px 14px 10px 18px;border-radius:999px;background:rgb(23,27,38);border:1px solid rgb(50,58,79);box-shadow:0 8px 24px rgba(0,0,0,.45);font:600 14px/1.2 -apple-system,system-ui,sans-serif;color:rgb(255,255,255);";a.href=targetUrl;a.target="pokecatch_helper_mobile";a.rel="opener";a.textContent=en?"Open Poke'Catch Helper →":"打开 Poke'Catch 攻略助手 →";a.style.cssText="color:rgb(255,255,255);text-decoration:none;white-space:nowrap;";a.addEventListener("click",function(){setTimeout(rmPill,400)});x.type="button";x.textContent="×";x.setAttribute("aria-label",en?"Close":"关闭");x.style.cssText="appearance:none;-webkit-appearance:none;border:0;background:transparent;color:rgb(167,176,198);font:700 18px/1 system-ui,sans-serif;padding:2px 6px;cursor:pointer;";x.addEventListener("click",rmPill);d.appendChild(a);d.appendChild(x);(document.body||document.documentElement).appendChild(d);}})();
```

### 2. 油猴脚本（刷新页面自动常驻顶栏精灵球按钮）
- 脚本直链：`https://raw.githubusercontent.com/Sear-deku/pokecatch-dist/v3.4.0/mobile/pokecatch-helper.user.js`
- 详细说明见 [mobile/README.md](mobile/README.md)
