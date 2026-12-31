# Poke'Catch 实时攻略助手 · 手机端零安装使用指南 (v3.4.0)

同一套功能，**iPhone / 安卓 / 电脑全平台通吃**。书签启动器会直接打开独立的移动端助手页面（`https://sear-deku.github.io/pokecatch-dist/mobile/`），在你的浏览器本地通过跨页安全通道读取当前游戏页存档——**零外链脚本注入、零占用游戏存储配额、永久免改书签**（后续发版自动同步到最新版）。

---

## 方式一：零安装书签启动器（推荐 · iPhone Safari / 手机 Chrome / 手机 Edge 通用）

**不装任何 App、不装任何插件**，一次配置永久生效：

1. 在手机浏览器打开 [pokecatch-online.app](https://pokecatch-online.app)，点底部「分享」→「**添加书签**」，名称改为 **「PokeCatch 助手」**。
2. 打开浏览器书签列表，**编辑**刚刚保存的书签，把「网址 / URL」清空并整段替换为下面这一行代码后保存：

```text
javascript:(function(){if(location.origin!=="https://pokecatch-online.app")return;var O="https://sear-deku.github.io",U="https://sear-deku.github.io/pokecatch-dist/mobile/",G=function(k){try{return localStorage.getItem(k)}catch(e){return null}},lang=function(){var m=G("pc_helper_lang_v1"),g=G("pokecatch.lang")||"",l=(m==="zh"||m==="en")?m:(g.trim()||(navigator.language||""));return !l||/^zh/i.test(l)?"zh":"en";},N=(function(){try{var b=new Uint8Array(12);crypto.getRandomValues(b);return Array.from(b,function(x){return x.toString(36).padStart(2,"0")}).join("").slice(0,20);}catch(e){return Math.random().toString(36).slice(2)+Date.now().toString(36);}})(),R=function(){return {v:1,saveRaw:G("gachamon-save-v1"),dayRaw:G("pokecatch.dayfile"),wbRaw:G("pc-wb-snap"),friendsRaw:G("pc_helper_friend_lends_v1"),gameLang:G("pokecatch.lang")||"",readAt:Date.now()};},rmPill=function(){var p=document.getElementById("pc-m-launch-pill");if(p)p.remove()},S=window.__POKECATCH_COMPANION_BRIDGE__;if(!S){S=window.__POKECATCH_COMPANION_BRIDGE__={nonces:{},order:[],win:null,sid:Date.now()+"-"+Math.random().toString(36).slice(2),startedAt:Date.now(),seq:0};window.addEventListener("message",function(e){if(e.origin!==O||!e.source||!e.data)return;var d=e.data;if((d.type==="PC_MOBILE_READY"||d.type==="PC_MOBILE_SYNC_REQ")&&typeof d.nonce==="string"&&S.nonces[d.nonce]){rmPill();S.win=e.source;var st=R();st.sessionId=S.sid;st.sessionStartedAt=S.startedAt;st.seq=++S.seq;try{e.source.postMessage({type:"PC_MOBILE_STATE",nonce:d.nonce,payload:st},O)}catch(err){}}});}S.nonces[N]=1;S.order.push(N);while(S.order.length>5){delete S.nonces[S.order.shift()]}var targetUrl=U+String.fromCharCode(35)+"n="+N,w=null;try{w=window.open(targetUrl,"pokecatch_helper_mobile")}catch(e){}if(w){rmPill();S.win=w;try{w.focus()}catch(e){}var st=R();st.sessionId=S.sid;st.sessionStartedAt=S.startedAt;st.seq=++S.seq;try{w.postMessage({type:"PC_MOBILE_STATE",nonce:N,payload:st},O)}catch(e){}}else{rmPill();var en=lang()==="en",d=document.createElement("div"),a=document.createElement("a"),x=document.createElement("button");d.id="pc-m-launch-pill";d.style.cssText="position:fixed;left:16px;right:16px;max-width:340px;margin:0 auto;bottom:calc(20px + env(safe-area-inset-bottom,0px));z-index:2147483647;display:flex;align-items:center;justify-content:center;gap:10px;padding:10px 14px 10px 18px;border-radius:999px;background:rgb(23,27,38);border:1px solid rgb(50,58,79);box-shadow:0 8px 24px rgba(0,0,0,.45);font:600 14px/1.2 -apple-system,system-ui,sans-serif;color:rgb(255,255,255);";a.href=targetUrl;a.target="pokecatch_helper_mobile";a.rel="opener";a.textContent=en?"Open Poke'Catch Helper →":"打开 Poke'Catch 攻略助手 →";a.style.cssText="color:rgb(255,255,255);text-decoration:none;white-space:nowrap;";a.addEventListener("click",function(){setTimeout(rmPill,400)});x.type="button";x.textContent="×";x.setAttribute("aria-label",en?"Close":"关闭");x.style.cssText="appearance:none;-webkit-appearance:none;border:0;background:transparent;color:rgb(167,176,198);font:700 18px/1 system-ui,sans-serif;padding:2px 6px;cursor:pointer;";x.addEventListener("click",rmPill);d.appendChild(a);d.appendChild(x);(document.body||document.documentElement).appendChild(d);}})();
```

3. 以后玩游戏时，点一下地址栏/书签里的 **「PokeCatch 助手」**：
   - 如 Safari 首次提示「此网站正在尝试打开一个弹出窗口」，点 **「允许」** 即可（若点了阻止，点游戏页底部浮出的 **「打开 Poke'Catch 攻略助手 →」** 胶囊按钮也可直接打开）。
   - 游戏页不关闭期间，切回助手标签页或点侧栏 **「同步」** 即可即时刷新最新进度，无需反复点书签。

---

## 方式二：油猴脚本版（部分支持跳过页面限制的安卓浏览器）

- **脚本直链**：`https://raw.githubusercontent.com/Sear-deku/pokecatch-dist/v3.4.0/mobile/pokecatch-helper.user.js`
- 提示：因游戏站已启用严格内容安全策略（CSP），iPhone Safari 请优先使用上方的 **方式一（书签启动器）**。

---

## 方式三：电脑端扩展商店（推荐电脑玩家）

- **Chrome Web Store**：<https://chromewebstore.google.com/detail/palpjogoneklmfdjncddkpliihohkkpj>
- **Microsoft Edge 扩展商店**：<https://microsoftedge.microsoft.com/addons/detail/mbccaaikodijjaacnnljbgdmpfbahpip>
