// ==UserScript==
// @name         Poke'Catch 实时攻略与模拟助手
// @namespace    https://github.com/Sear-deku/pokecatch-dist
// @version      3.4.0
// @description  宝组急冻鸟的献礼｜Poke'Catch 手机与桌面通用页内助手（实时同步、双图鉴、超级石、地下通道、升阶与活动推荐）
// @author       Sear-deku
// @match        https://pokecatch-online.app/*
// @run-at       document-idle
// @grant        none
// @updateURL    none
// ==/UserScript==

(function(){
  if(location.origin!=="https://pokecatch-online.app")return;
  if(window.__POKECATCH_MOBILE_HOST__){if(false)window.__POKECATCH_MOBILE_HOST__.openDrawer();return}
  var h=["https://cdn.jsdelivr.net/gh/Sear-deku/pokecatch-dist@v","https://gcore.jsdelivr.net/gh/Sear-deku/pokecatch-dist@v","https://fastly.jsdelivr.net/gh/Sear-deku/pokecatch-dist@v"],i=0;
  (function next(){
    var s=document.createElement("script");
    if(i===h.length||!("integrity" in s)){
      delete window.__POKECATCH_BOOKMARKLET_LAUNCH__;delete window.__POKECATCH_LAUNCH_KIND__;
      const GAME_LANG_KEY = "pokecatch.lang";
  function readLanguage(key) {
    try { return localStorage.getItem(key) || ""; } catch { return ""; }
  }
  function resolveLanguage(manual, gameLang) {
    if (manual === "zh" || manual === "en") return manual;
    let locale = typeof gameLang === "string" ? gameLang.trim() : "";
    if (!locale) {
      try { locale = globalThis.chrome?.i18n?.getUILanguage?.(); } catch {}
      if (!(globalThis.process?.versions?.node && !globalThis.document)) {
        locale ||= globalThis.navigator?.language || globalThis.navigator?.languages?.[0];
      }
    }
    return !locale || /^zh/i.test(locale) ? "zh" : "en";
  }
      alert(resolveLanguage(readLanguage("pc_helper_lang_v1"),readLanguage(GAME_LANG_KEY))==="en"?"Could not load or verify the helper. Update the launcher.":"助手加载或校验失败，请更新启动器");return
    }
    s.crossOrigin="anonymous";s.integrity="sha384-8+cho6f3VAfH7JQsNGhCDktKLO+uCPgsIY/Zwc0xmdJXvm73s8ksCSOPhofTHX8z";s.src=h[i++]+"3.4.0/mobile/pokecatch-helper.bundle.js";
    s.onerror=function(){s.remove();next()};
    window.__POKECATCH_BOOKMARKLET_LAUNCH__=false;
    window.__POKECATCH_LAUNCH_KIND__="userscript";
    (document.head||document.documentElement).appendChild(s)
  })()
})();
