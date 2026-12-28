// ==UserScript==
// @name         Poke'Catch 实时攻略与模拟助手
// @namespace    https://github.com/Sear-deku/pokecatch-dist
// @version      3.1.1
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
    if(i===h.length||!("integrity" in s)){delete window.__POKECATCH_BOOKMARKLET_LAUNCH__;delete window.__POKECATCH_LAUNCH_KIND__;alert("助手加载或校验失败，请更新启动器");return}
    s.crossOrigin="anonymous";s.integrity="sha384-693Ue+xmdXAKkmfJwAJwCmp2KfQ36NfJn9ILKqw08qAYT0gAz2F5xQTHXCDFjEtu";s.src=h[i++]+"3.1.1/mobile/pokecatch-helper.bundle.js";
    s.onerror=function(){s.remove();next()};
    window.__POKECATCH_BOOKMARKLET_LAUNCH__=false;
    window.__POKECATCH_LAUNCH_KIND__="userscript";
    (document.head||document.documentElement).appendChild(s)
  })()
})();
