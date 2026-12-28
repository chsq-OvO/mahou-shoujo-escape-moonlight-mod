# patches/ — 本改版相对上游 0.04 的补丁（供审核）

基准：`Nerou2/mahou-shoujo-escape-godot` 的 tag **`0.04`**（commit `cf290934b2933574468485ffbbedd488642956ed`）。
补丁由「上游同路径文件 → 本仓库 `new_mod/`」生成，标准 unified diff（`git apply` / `patch -p1` 均可读）。

**把三个补丁全部应用到上游 0.04 后，得到的 18 个文件与本仓库 `new_mod/` 逐字节一致**（已用 `git apply --check` / `git apply` + `cmp` 在 LF 化后的上游 0.04 副本上验证）。

| 补丁 | 文件数 | 说明 |
|---|---|---|
| [`canonical-13.patch`](canonical-13.patch) | 13 | 直接基于上游 0.04 **同一路径源码**合并的派生文件；diff 干净，可逐行审 |
| [`gdre-based-2.patch`](gdre-based-2.patch) | 2 | `factory/factory.gd`、`factory/title_screen.gd`；基于 GDRE **反编译稿**合并，diff 带反编译风格噪声，请看语义 |
| [`new-files-3.patch`](new-files-3.patch) | 3 | 3 个新增文件（上游无对应文件） |

> `new_mod/` 这 18 个文件是 2026-12-27 从上游 0.04 源码 + 我们 0.03-fix4 改版源码（及 GDRE 反编译稿）合并、适配而来；过程见 `docs/0.04移植构建记录-20261227.md`、`docs/0.04更新内容与影响评估-20261227.md`。

## canonical-13.patch

| 文件 | 行变化 | 改动要点 |
|---|---|---|
| `factory/command_panel.gd` | +237 / −15 | 右侧立绘「放大」按钮与放大视图（独立转向/旋转/缩放 1.0–2.8、看背面）；立绘与装备栏按 `view_body()`（外观 twin）绘制；布局微调 |
| `factory/foot_placement.gd` | +1 / −1 | 脚部携带展示改用 `player.view_body()` |
| `factory/hook_trial.gd` | +5 / −3 | 立绘/脚部展示改用 `view_body()`；订阅外观 twin 的 `equipment_changed` 以刷新立绘 |
| `factory/inventory_bar.gd` | +26 / −5 | 8 格背包：上排新 4 格 + 下排原 4 格（`POCKET_TOP_START` 之后归上排）；法力 5 才显示背包行；腿环两格储物条排在右上、装备栏底部对齐向上生长 |
| `factory/pause_menu.gd` | +83 / −11 | 去掉「郊狼」配对入口；新增金色描边按钮「✦ 月光工坊（F8）」（初版小人选择器下方），点击开面板、F8 热键；面板打开时隐藏暂停菜单、关闭后恢复；原 `_open_pairing` 移除 |
| `factory/portrait_panel.gd` | +137 / −7 | 外观 twin 的表情/立绘判定；胸部绳/带叠层（独立配色/等级）；纯外观展示相关渲染 |
| `factory/save_slots.gd` | +3 / −3 | 存档校验：背包格数接受 `1/2/3/4/8`（旧 0.03fix 存档仍可读；读档时补齐到 8 格） |
| `factory/struggle_trial.gd` | +1 / −2 | 展示改用 `inspector.body.get_parent().view_body()` |
| `mods/k9/distribution.gd` | +124 / −17 | K9 对工坊的适配：`_opening_blocked` / `_fit_blocked` / `_accessory_slots` / `_gag_slots` / `_front_slots` 等**整批预检**——先检查外观盾与槽位、再执行移除/签名/随机抽取；修正尾巴不重复占槽、已在用的跳蛋槽不被误认，失败不破坏原有装备 |
| `player/body_parts.gd` | +91 / −2 | 外观 twin 支持：`free_kinds`（任意外观件）、`block_new_bindings`（纯外观严格模式）、`cosmetic_block_source` + `_appearance_blocked()` / `_binding_touch_slots()`（**按槽拦截**：外观占用的槽整次拦截真实穿戴，空槽放行）；K9 蛋槽/尾巴槽容量判定；腿环储物槽判定等 |
| `player/inventory.gd` | +9 / −2 | `MAX_POCKETS = 8`、`pockets` 初始 8 格；新增 `backpack_capacity()`（局内 8 格）；保留官方 `pocket_capacity()` 用于局外仓库/装包 |
| `player/player.gd` | +24 / −3 | 挂载 `CosmeticBody`（外观 twin）与 `CosmeticRestraints` 控制台；`view_body()`；8 格背包容量；`can_access_pocket` 增加 `magic_proficiency >= 5`（其余条件保留） |
| `player/talent_build.gd` | +3 / −3 | 天赋说明文字：局内背包 8 格（法力 5 起）、出发背包仍为原规则 |

## gdre-based-2.patch

| 文件 | 行变化 | 改动要点（语义） |
|---|---|---|
| `factory/factory.gd` | +381 / −308 | 自动对准（魔法弹蓄力/瞬发、枪械开火朝向最近可见敌人；眼罩/拘束臂时不索敌）；巡逻暂停同时停住 `PatrolEncounter`；0.04 新内容（环境借力/湿绳/恢复阶段等）的挂接；去郊狼入口等界面相关调整 |
| `factory/title_screen.gd` | +409 / −420 | 社区模组界面（K9 收押/屏幕水痕选项透传）、K9 开关门控；去掉「郊狼」配对入口；标题页来源/致谢文字；移动端版式与 0.04 标题页改动 |

**为什么 diff 大**：这两个文件在我们工程里是 GDRE 反编译稿（由 0.03-fix4 反编译稿合并 0.04 反编译稿），与上游 canonical 源码的**写法**有系统性差异（例如多行 if/else 的展开形、枚举/类型标注写法、空行）。所以 diff 里有很多「看起来整段变了、语义相同」的行。审阅建议：

- 对照下面「去哪里看哪些功能」逐项核对行为；或
- 直接拿 `new_mod/factory/factory.gd` 与上游 `factory/factory.gd` 做语义比对（变量/函数/常量差异）。

## new-files-3.patch

| 文件 | 行数 | 内容 |
|---|---|---|
| `factory/cosmetic_restraints.gd` | 2036 | F8「✦ 月光工坊」控制台：宿主节点、双页框架、**拘束工坊**（目录 32 行 → K9 开启 35 行、五类筛选、搜索、逐槽穿脱/换上、3 个自存预设、预设全套/刷新/解除当前层（保留腿环）/全部脱下、**作用层切换**：真实生效 / 纯外观·按槽拦截、关闭时释放、跨对局保存外观）；K9 接入与门控；文件头注明：修改器页 `trainer.gd` 移植自巧琳 `gfactory_online04`（见 `NOTICE.md`），工坊交互结构参考之、内容为本仓库重做；顶部另有来源常量 `SOURCE_REPOSITORY`（仓库 URL；不在界面显示、不联网、不影响玩法），用于在程序/字节码里留下来源入口 |
| `factory/moonlight_console/trainer.gd` | 1303 | **修改器页（第一个页签）**：31 项 + 3 张本地附加卡（淫纹状态、抽奖币（每次 +100 / 清空，同时写关卡内存档与存档文件）、无限火力）；文件头注明「移植自巧琳的 gfactory_online04，适配单机」；0.04 适配（`PatrolEncounter` 暂停、一秒脱缚 0.01 耐久、跨魔法 5 点发 `inventory.changed`、`all_off_real` 跳过 `GARTER` 等） |
| `factory/moonlight_console/console_util.gd` | 115 | 移植后的 `trainer.gd` 所需的宿主接口（属性/拘束/传送/魔法币/拘束盒/警察等的读写与动作） |

## 如何应用

上游 tag 0.04 的 `.gd` 是 **CRLF**；本仓库用 `.gitattributes` 固定 **LF**，补丁按 LF 生成，所以先把上游工作区弄成 LF 最省事：

```bash
# 取上游 0.04（克隆时就关掉 autocrlf，保证检出为 LF）
git -c core.autocrlf=false clone https://github.com/Nerou2/mahou-shoujo-escape-godot.git nerou2
cd nerou2
git -c core.autocrlf=false checkout 0.04

# 应用（把 $R 换成你 clone 的本仓库根目录）
R=/path/to/mahou-shoujo-escape-moonlight-mod
git apply "$R/patches/canonical-13.patch" "$R/patches/gdre-based-2.patch" "$R/patches/new-files-3.patch"
git status --short     # 期望：13 个 M + 3 个 ??（新增）
```

如果上游工作区已经是 CRLF（Windows 默认检出常见），加 `--ignore-whitespace` 也能应用（已验证）：

```bash
git apply --ignore-whitespace "$R/patches/canonical-13.patch" "$R/patches/gdre-based-2.patch" "$R/patches/new-files-3.patch"
```

验证结果与本仓库 `new_mod/` 一致（忽略行尾 CR）：

```bash
for f in $(cd "$R/new_mod" && find . -name '*.gd' | sed 's|^\./||'); do
  cmp -s <(tr -d '\r' < "$f") "$R/new_mod/$f" || echo "DIFF $f"
done
# 无输出 = 18 个文件一致
```

不想用补丁也可以直接对照：`new_mod/` 里 18 个文件保持游戏内相对路径（`factory/`、`player/`、`mods/k9/`），逐个覆盖到上游 0.04 源码树同名位置即可；`git diff` 效果与上述补丁相同。

## 去哪里看哪些功能

| 功能 | 文件 |
|---|---|
| 修改器页（第一页签），31 项 + 3 卡 | `new_mod/factory/moonlight_console/trainer.gd`、`console_util.gd`（新增） |
| 拘束工坊页（第二页签）：目录/筛选/搜索/预设/作用层/存档 | `new_mod/factory/cosmetic_restraints.gd`（新增） |
| F8 入口、暂停菜单入口、标题页入口 | `factory/factory.gd`、`factory/pause_menu.gd`、`factory/title_screen.gd` |
| K9 收押接入工坊（开关门控、冲突预检、尾巴/蛋槽） | `factory/cosmetic_restraints.gd`、`player/body_parts.gd`、`mods/k9/distribution.gd` |
| 自动对准 | `factory/factory.gd` |
| 手机 UI / 触屏（暂停菜单、底部装备栏、8 格背包、腿环储物、立绘放大等） | `factory/command_panel.gd`、`inventory_bar.gd`、`portrait_panel.gd`、`pause_menu.gd`、`save_slots.gd`、`hook_trial.gd`、`struggle_trial.gd`、`foot_placement.gd` |
| 外观 twin / 纯外观·按槽拦截 / 真实-外观切换 | `player/player.gd`、`player/body_parts.gd`、`factory/portrait_panel.gd`、`factory/cosmetic_restraints.gd` |
| 角色/背包/天赋/存档兼容 | `player/player.gd`、`player/inventory.gd`、`player/body_parts.gd`、`player/talent_build.gd`、`factory/save_slots.gd` |
| 自测（169 项） | `selftest/tests.gd` + `src/make_selftest.py`（说明见 README「从源码构建 → 4) 自测」） |
| 开发 / 复核 / 验收记录 | `docs/` |

## 已做过的验证（对应的成品）

- 18/18 `.gd` GDRE 编译通过（Godot 4.7.2 / bytecode 4.5.0-stable）
- 自测 `169 PASS / 0 FAIL`（隔离 `APPDATA`、headless）
- PC headless 冒烟退出 0；窗口冒烟（标题页/读档/F8/拘束工坊/K9 开关与尾巴穿戴）
- Android 共存包静态校验 `ALL ANDROID STATIC CHECKS PASSED`（索引 4525、18 个 gdc 逐字节一致、4619 个未改文件一致、v1/v2/v3 签名）
- 记录：`docs/0.04移植构建记录-20261227.md`、`docs/0.04修复验收记录-20261227.md`、`docs/0.04_K9接入工坊验收记录-20261227.md`、`docs/0.04移植独立复核-Codex-20261227.md`
