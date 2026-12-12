# Sister — God Emperor's Beacon HUD / 修女·神皇信标 HUD

[English](README.md) · [下载安装包](https://github.com/Mai-icy/Sister-God-Emperors-Beacon-HUD/releases)

在准星下方显示修女“神皇的信标”的实际层数，例如 **18 / 25**；满层变金色。带 25 格进度条和可选的轻微呼吸高亮。数字和格子条可以独立定位，并可调整大小。没有背景、顶部装饰横条、天赋名称文字或效果预览功能。

英文天赋名称采用官方的 [God Emperor's Beacon](https://playdarktide.com/news/feature-highlight-sisters-novitiate-talents-and-acts-of-faith)。内部 Mod ID 仍为 `SisterStackHUD`，已有保存设置继续生效。

## 使用

1. 将 `SisterStackHUD` 文件夹放入游戏的 `mods` 目录。
2. 在 `mods/mod_load_order.txt` 单独添加一行 `SisterStackHUD`，只添加一次。
3. 重启游戏，在 **Mod 设置 → 修女·神皇信标 HUD** 中调整。

仅依赖现有的 Darktide Mod Loader 和 Darktide Mod Framework。不需要图片、额外资源包或其他 HUD Mod。

## 追踪对象

- 专门追踪神皇的信标（`dauntless_keystone_radiance`）：击退命中／格挡积累的 25 层基石增益，满层后消耗足够信仰触发效果。
- 只有本地玩家是修女、当前配装确实选中神皇的信标，且对应增益已存在时才显示。
- 未点此天赋、改用其他天赋或切换其他职业时隐藏。
- 读取 `Buff:visual_stack_count()`，与游戏原生 Buff 显示口径一致。Radiance 的后台叠层 Buff 包含额外的基础层，不能把后台 26 层直接显示为 26。
- 只显示本地角色的数据，不显示队友的层数，不修改任何天赋、层数或网络消息。

## 设置

- 整体水平／垂直偏移：相对屏幕中心，默认 `0 / 81`，位于准星下方。受游戏 HUD 缩放影响。
- **数字水平／垂直偏移**与**格子条水平／垂直偏移**：分别移动数字和整条格子，默认均为 0。负数向左／上，正数向右／下。基于整体位置作额外偏移，偏移量不随 Mod 的整体大小成倍变化。
- **整体大小（%）**：25%–250%，同步缩放数字和下方层数条，保持所选中心位置不变。
- 字号、整体不透明度、零层是否显示、分段层数条、满层呼吸效果。字号可在整体缩放基础上单独调整数字。
- **大厅始终隐藏**。进入任务或训练场后按原有规则显示；切换场景时也隐藏，避免残留旧层数。
- 满层消耗或过期后，下一次采样自动显示当前值；采样间隔为 0.05 秒。零层显示可以关闭。
- 在非存活 HUD 状态下由原生 HUD 可见性组隐藏。菜单、加载、过场等状态遵循游戏 HUD 的绘制规则。

## 卸载与恢复

可通过 Mod 管理器禁用，或在 `mod_load_order.txt` 中删除／注释 `SisterStackHUD` 这一行并重启。它不更改其他 Mod 的代码。

## 开发与验证

1.3.2 修复已点神皇的信标却不显示的问题：游戏实际将天赋存为含 `tier` 的表，旧版仅接受数字或布尔值，导致误判。已用游戏原生天赋解析函数和实际天赋节点复现旧版问题并验证修复。

1.3.1 移除背景及背景不透明度设置，并移除效果预览功能。始终显示实际层数；旧配置中的背景和预览值不再读取，其余设置保留。

1.3.0 按用户要求改名为“修女·神皇信标 HUD”，专门追踪神皇的信标，并在正常显示和预览中检查职业及当前天赋。内部 ID 保持不变。

1.2.1 修复设置名称与说明中百分号未转义导致的 DMF `(localize)` 启动报错。

1.2.0 将用户当前配置设为新默认值：整体位置 `0 / 81`、字号 28、整体大小 100%、整体不透明度 100%、背景不透明度 0%；自动识别、零层显示、分段条和满层呼吸开启，预览关闭。已有保存设置保持原值。

开发参考了 [deluxghost/darktide-skills](https://github.com/deluxghost/darktide-skills)，使用其 create-mod 模板及 modding、UI、source-search 指引。使用 2026-12-12 从本机安装中提取的 23 个相关 Lua 文件核对天赋、Buff 和 HUD 接口。

作者先前已进行游戏内实测，随后发现 1.3.1 在点亮天赋后仍不显示。1.3.2 已修复并通过针对实际数据格式的回归检查，修复后的游戏内确认待完成。检查结果见配套 `validation.txt`。

由 Mai-icy 维护，使用 OpenAI Codex 辅助开发，代码由 AI 辅助生成。项目使用 [MIT 许可证](LICENSE)，原始模板的版权和许可声明保留在 [THIRD_PARTY_NOTICES.txt](THIRD_PARTY_NOTICES.txt) 中。
