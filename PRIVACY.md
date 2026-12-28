# 隐私政策 / Privacy Policy

**Poke'Catch 实时攻略与模拟助手**（以下简称「本助手」）坚持**本地优先、不自动上传任何游戏存档与个人数据**原则：

1. **不自动收集、不上传任何个人或存档数据**
   本助手仅在你的浏览器本地读取当前已打开的 `https://pokecatch-online.app` 游戏页面进度（如背包精灵、图鉴进度、地下通道槽位与道具库存），所有分析、战斗模拟与配队推演均完全在本地浏览器中完成，**绝不会将你的游戏存档、训练家 ID、好友名单、或地下通道历史战报发送到任何服务器**。
2. **用户主动提交的问题反馈（完全可选）**
   - 仅当你主动点击「提交反馈」并明确触发提交或跳转 GitHub Issue 时，才会发送你自行填写的标题与描述（仅在接入私密直连通道且你主动填写时才会向作者私密附带可选联系方式）；可选勾选的「环境诊断」仅包含当前页面与界面筛选、助手版本号、运行端、图鉴数据版本、连接方式与主题/视口（绝不含任何存档进度、精灵盒子、好友名单或历史战报；取消勾选则完全不发送任何页面与环境信息），异常摘要默认为关闭状态、仅在勾选时附带且经过自动脱敏处理。
   - 公开提单与剪贴板复制路径会自动移除联系方式字段并对正文执行公开级脱敏。
3. **本地存储用途**
   - 浏览器本地存储（扩展 `chrome.storage.local` / 移动端 `IndexedDB`）仅用于保存你的界面主题偏好、地下通道历史战报记录、反馈冷却时间、离线图鉴缓存，以及扩展端用于断连只读浏览的 24 小时自动过期本地存档快照（绝不离开本机）。
   - 你可以随时在助手页面导出或删除本地战报记录。
4. **只读公网访问范围**
   - 仅从游戏官方静态接口读取每日活动日程/世界 Boss 公告（只读，不携带个人凭证）。
   - 仅从官方公开分发仓库（`Sear-deku/pokecatch-dist` 及 jsDelivr 镜像）获取静态游戏图鉴数据更新与版本号清单（仅下载公开静态文件，不回传任何用户信息）。
5. **无广告、无统计埋点、无账号介入**
   本助手不包含任何第三方统计脚本、广告 SDK 或游戏数值修改代码，也不会在未经你操作的情况下自动触发战斗或消耗每日次数。

---

## English Summary

**Poke'Catch Companion & Simulator** runs **100% locally** for all gameplay analysis and never uploads your save data:
- **Zero automatic data collection**: Your game save, trainer identity, friend list, team roster, and Underground battle logs never leave your device.
- **Optional user-initiated feedback**: Only when you explicitly open "Submit Feedback" and choose to submit or open GitHub does the report you authored get sent (optional contact remarks are sent privately to the author only on the direct channel and stripped on Copy/GitHub); optional environment info includes only app/data versions, runtime, connection mode, theme/viewport, and active UI tab/filter selections (never save progress, roster, friends, or run logs—and unchecking it sends zero page/version/runtime metadata). Sanitized error summaries are opt-in (off by default).
- **Local-only storage**: Browser storage is used strictly for UI preferences, Underground history logs, feedback cooldown timestamps, cached static game data, and (in the browser extension) a local-only 24-hour auto-expiring offline save snapshot for read-only viewing when the game tab is closed.
- **Read-only public fetches**: Only public static game schedules and public release metadata (`Sear-deku/pokecatch-dist`) are fetched—no analytics, no tracking, no ads, and no automated battle launches.
