# 逃出地下工厂 0.04 改版（源码仓库）

《魔法少女又白给了 · 逃出地下工厂》0.04 的社区改版 mod 的**源码仓库**。
本仓库只包含我们改动的代码（GDScript）、自测、构建脚本和文档；**不包含游戏素材、截图或官方二进制**。

- 上游游戏工程：[Nerou2/mahou-shoujo-escape-godot](https://github.com/Nerou2/mahou-shoujo-escape-godot)
- 改版所基于的上游版本：**tag `0.04`**（commit [`cf290934b2933574468485ffbbedd488642956ed`](https://github.com/Nerou2/mahou-shoujo-escape-godot/tree/cf290934b2933574468485ffbbedd488642956ed)）
- 当前源码对应成品：2026-12-28 重打的「第三版 + 来源常量 + 抽奖币调整」（生产脚本 **18 个**，自测 **169 PASS / 0 FAIL**，PC + Android 共存包；成品哈希见下面「成品哈希」）

> 非官方改版，与 Nerou2 无关。依据 [GNU GPL v3](LICENSE)（`GPL-3.0-only`）发布，详见下面「许可」。

## 改版内容

在官方 0.04 的基础上：

- **F8 控制台（面板标题「✦ 月光工坊」；暂停菜单「初版小人」下方也有入口）**，两个页签：
  - **修改器（第一页，31 项 + 3 张本地附加卡）**：31 项 = 无限体力、无限魔力、储存回满、属性拉满、移动加速×2.5、隐身、巡逻暂停、法术无冷却、快感清零、不会摔倒、拘束自动脱落、强制取下拘束、警戒清零锁定、敌人失能、秒开所有门柜、补门禁卡、解除押送、传送出口、传送箱柜、一秒脱缚（极低耐久）、立即力竭、快感拉满、立刻摔倒、警戒拉满、全图警报、强制收押、引来拘束盒、加固全身拘束、拘束全部上锁、锁住行动、耐久拉满；附加卡 = 淫纹状态、抽奖币（每次点击 +100，可清空归零；同时写关卡内存档 `player.build.progress` 与对应个人/预设档的存档文件，避免撤离结算时被内存旧值覆盖）、无限火力。只改真实身体，开关可还原；「巡逻暂停」同时停住 0.04 的就地检查驱动（`PatrolEncounter`），「一秒脱缚」把耐久降到极低正值（0.01，K9 Plus 保留 1 点下限）。
  - **拘束工坊（第二页）**：32 个逻辑行（K9 开启后再 +3 行 = 35），五类筛选（全部 / 头颈与躯干 / 双臂与手部 / 下身与足部 / 特殊与跳蛋），可检索、逐槽穿戴/换上/取下；保留「预设全套」「刷新」「解除当前层（保留腿环）」「全部脱下」和 3 个自存预设。作用层可切换：**真实生效**（直接写真实身体、随存档）与**纯外观·按槽拦截**（只写外观 twin；真实身体碰到外观已占槽时整次拦截、空槽放行；读档/内部还原不走门禁）。「解除当前层」保留腿环及腿环两格储物。
- **K9 接入拘束工坊**：前爪套/后爪套（轻型、标准、Plus 三档）、尾巴（2/3/4 级）；只在标题页「社区模组 → K9 收押」开关开启时显示（`Options.k9_enabled`），未开启时隐藏/不计入/不可穿/不进预设；冲突按官方 `mods/k9/actions.gd` 规则预检，失败不会先清掉旧装备；尾巴占一个跳蛋槽（跳蛋容量 3→2），跳蛋清空不碰尾巴；预设/状态与清除语义已适配。K9 纯外观盾下的配发由 `body_parts.gd` 兜底 + `mods/k9/distribution.gd` 整批预检（本轮新增的脚本）。
- **触屏/手机版式**（来自 0.03-fix4 手机 UI 版）：暂停菜单入口、底部装备栏、8 格背包、腿环两格储物右上布局与装备栏避让、右侧立绘放大/看背面/按当前显示身体绘制。
- **自动对准**（只转人物朝向，弹体不追踪）：魔法弹蓄力全程自动面向最近可见敌人；「时代变了的枪」开火帧转向最近的可见敌人（狙击枪激光预览同向，步枪原有散布保留）；戴眼罩、被拘束臂控制时不自动索敌；无可见敌人时维持原玩法。
- **去掉郊狼入口**：标题页、暂停菜单的「郊狼」配对按钮已删（底层 DeviceLink 自动加载未改，不点配对时保持空闲）；删除独立纯外观版（标准版内的真实/纯外观作用层切换保留）。
- **保留官方 0.04 内容**：社区模组（屏幕水痕、K9 收押）、环境借力、足部携带、湿绳、恢复阶段、Talent 预设、存档校验等；0.03-fix4 的旧存档可读。
- **代码构成**：改动了 18 个脚本 —— **15 个官方派生**（14 个沿用 0.03-fix4 改版的派生脚本 + 新增的 `mods/k9/distribution.gd`）+ **3 个自研**（`factory/cosmetic_restraints.gd`、`factory/moonlight_console/trainer.gd`、`factory/moonlight_console/console_util.gd`）。

完整技术记录见 [`docs/`](docs/)：

| 文档 | 内容 |
|---|---|
| `docs/0.04更新内容与影响评估-20261227.md` | 官方 0.04 更新点与对改版的移植影响评估 |
| `docs/0.04移植构建记录-20261227.md` | 合并方式、冲突处理、编译/打包/验证结果与成品哈希（第二/三版） |
| `docs/0.04移植独立复核-Codex-20261227.md` | 独立只读复核报告（5 条问题） |
| `docs/0.04修复验收记录-20261227.md` | 复核修复与腿环白名单的验收（第二版） |
| `docs/0.04_K9接入工坊验收记录-20261227.md` | K9 接入工坊与社区模组开关门控的验收（第三版） |
| `docs/0.04_来源提示重打记录-20261228.md` | 来源常量 + 首次重打记录（历史） |
| `docs/0.04_抽奖币调整记录-20261228.md` | 抽奖币卡片改为每次 +100 / 可清空后的重打与验证（当前成品） |

## 如何审核改动（给原作者 / 审核者）

本仓库不含游戏本体；审核只需要比较 `new_mod/` 与上游 tag `0.04` 的同路径文件。

1. **直接读补丁** — [`patches/`](patches/) 是从上游 `0.04`（`cf290934…`）到本仓库 `new_mod/` 的 unified diff，分三个文件：
   - [`patches/canonical-13.patch`](patches/canonical-13.patch)：13 个直接基于上游**同路径源码**合并的文件，可逐行读；
   - [`patches/gdre-based-2.patch`](patches/gdre-based-2.patch)：`factory/factory.gd`、`factory/title_screen.gd`，基于 GDRE 反编译稿合并，diff 含反编译写法噪声（大量语义相同的写法差异），请看行为；
   - [`patches/new-files-3.patch`](patches/new-files-3.patch)：3 个新增文件（`factory/cosmetic_restraints.gd`、`factory/moonlight_console/trainer.gd`、`factory/moonlight_console/console_util.gd`）。

   三个补丁全部应用到上游 `0.04` 后，18 个文件与本仓库 `new_mod/` 逐字节一致（已用 `git apply` + `cmp` 验证）。行尾：上游 0.04 的 `.gd` 是 CRLF，本仓库用 `.gitattributes` 固定 LF；补丁按 LF 生成，CRLF 工作区可加 `--ignore-whitespace` 应用。逐文件改动要点、功能→文件对照、应用/验证命令见 [`patches/README.md`](patches/README.md)。
2. **不用补丁** — `new_mod/` 的 18 个文件保持游戏内相对路径，按路径覆盖到上游 0.04 源码树，得到的就是本改版的完整源码。
3. **测试与记录** — `selftest/tests.gd` 是 169 项自测（用 `src/make_selftest.py` 并进 `cosmetic_restraints.gd` 后编译运行，见下面「自测」）；`docs/` 是移植、复核与验收记录；[`NOTICE.md`](NOTICE.md) 是来源声明（修改器页移植自巧琳 `gfactory_online04`、拘束工坊只借 UI / 内容重做、月光工坊为命名 / UI 风格 / 部分素材来源）。

## 分发说明（先看这条）

**本仓库只发布改动内容（源码、脚本、文档），不发布游戏本体，也不发布改版成品 exe / APK。** 改版的 exe / APK 内打包了官方游戏素材（立绘、音频、字体、文本等），而这些素材**不在 GPL 范围内、上游也不另行授予再分发许可**（见上游 [ASSET_RIGHTS.md](https://github.com/Nerou2/mahou-shoujo-escape-godot/blob/0.04/ASSET_RIGHTS.md)）。想运行改版，请先从[上游 Releases](https://github.com/Nerou2/mahou-shoujo-escape-godot/releases) 获取正版 0.04，再按本文「从源码构建」用官方底包 + 本仓库的源码/脚本自行构建。

### 成品哈希（对应本仓库源码；成品本身不在本仓库）

| 成品（QQ 群发出的改版包 `逃出地下工厂_改版_0.04.zip` 内，仅作对照） | 大小 | SHA-256 |
|---|---|---|
| `逃出地下工厂_改版_0.04.exe` | 389,404,944 B | `d23a44e1c7a4c9927613dfd457443eefc8418239d4af398cc24462ae7428ec41` |
| `逃出地下工厂_改版_0.04_Android_共存包.apk` | 313,343,525 B | `96d8abf521dd67831308cf0f440a09ff7300f7d6524c85050f9cbb8d866d0f60` |

- 发布包内另有 `改动记录.txt`（相对官方 0.04 的功能改动、18 个文件逐文件改动、版本记录、验证）与 `SOURCE.txt`。发布包名字不带「月光工坊 / 手机UI版」后缀，避免被误认为月光工坊发布的包；游戏内 F8 面板标题仍叫「✦ 月光工坊」（已在 NOTICE 署名）。
- 由 `new_mod/` 编译、打进官方 0.04 底包得到；过程与验证见 [`docs/0.04_抽奖币调整记录-20261228.md`](docs/0.04_抽奖币调整记录-20261228.md)（前一次重打见 [`docs/0.04_来源提示重打记录-20261228.md`](docs/0.04_来源提示重打记录-20261228.md)）。
- **改版包根目录的 `SOURCE.txt`** 写有本仓库地址、对应提交、审核入口与许可说明（给原作者 / 审核者看，游戏界面不显示）。
- 源码里另有来源常量 `SOURCE_REPOSITORY`（`new_mod/factory/cosmetic_restraints.gd` 顶部，不在界面显示、不联网、不影响玩法）：APK 的 `assets/factory/cosmetic_restraints.gdc` 解压后可直接搜到仓库 URL；PC exe 用 GDRE 反编译也能看到 `SOURCE_REPOSITORY` 与 `source_repository()`。

## 许可（重要）

- **本仓库的代码**（我们改动/新增的 GDScript、测试、构建脚本、文档）按 **GNU GPL 第 3 版，仅此版本（GPL-3.0-only）** 发布；全文见 [`LICENSE`](LICENSE)。无任何担保。
- **上游游戏代码**版权归 Nerou2 及贡献者所有（Copyright (c) 2026 Nerou2）；上游的源代码、测试、构建脚本同为 `GPL-3.0-only`（见上游 [LICENSE](https://github.com/Nerou2/mahou-shoujo-escape-godot/blob/0.04/LICENSE)）。本仓库的修改文件是上游 0.04 对应文件的衍生作品。
- **游戏素材不在 GPL 范围内。** 立绘、头像、图标、场景、模型、动画、音乐、角色语音、音效、字体、台词、剧情等非代码内容（包括代码文件中嵌入的台词/剧情）不在代码许可内；上游 [ASSET_RIGHTS.md](https://github.com/Nerou2/mahou-shoujo-escape-godot/blob/0.04/ASSET_RIGHTS.md) 说明公开仓库与游戏下载**不另行授予**这些素材的复制、修改、再分发或商用许可。
  - 因此本仓库**不包含**任何美术/音频/字体/素材文件、游戏截图或官方 exe/apk；要运行改版请自行从上游 Releases 获取 0.04 正版。
- 第三方代码与素材保留其原有版权和许可；见 [`NOTICE.md`](NOTICE.md)。

## 仓库结构

```
new_mod/                 改版的 18 个 GDScript（保持游戏内相对路径；覆盖到上游 0.04 源码树同名位置即可）
  factory/...  player/...  mods/k9/distribution.gd
patches/                 对上游 0.04 的 unified diff（canonical-13 / gdre-based-2 / new-files-3）与审核说明
selftest/tests.gd        自测（169 项）；title_screen_selftest.gd 为测试专用自动读档入口
src/make_selftest.py     生成 selftest 脚本（host + tests）
build_pc.sh              用 GDRE 把编译后的 gdc 打进官方 0.04 PC exe
gdc_to_android.js        把 GDRE 压缩字节码转成 Android 未压缩 GDSC
build_apk.py             替换官方 0.04 APK 中的 18 个 gdc + 3 个 remap，生成共存包
sign_apk.sh              zipalign + apksigner（口令改由环境变量提供，仓库不含密钥）
verify_apks.py           静态逐项校验（GDC 逐字节、未改文件一致、manifest/arsc、签名）
docs/                    开发与验收记录
LICENSE / NOTICE.md      许可与来源声明
```

`new_mod/` 也可以整体视为一个 patch set：把里面 18 个文件按相对路径覆盖到上游 `0.04` 源码树上，就是完整的改版源码（上游 0.04 代码 + 我们的改动）。现成的 unified diff 见 [`patches/`](patches/)。

## 从源码构建

> 构建/验证是在 Windows 11、Git Bash、Python 3.13、Node.js 24、GDRE Tools v2.7.4（Godot 4.7.2；bytecode 4.5.0-stable）下做的。没有在其它环境验证过。

需要的**外部输入**（不随仓库提供）：

1. 官方 **0.04 Windows 版 exe** 与 **0.04 Android APK**（从[上游 Releases](https://github.com/Nerou2/mahou-shoujo-escape-godot/releases) 下载，或官方发布页）。`build_pc.sh` / `build_apk.py` 会校验底包并只替换我们编译出的脚本。
2. [GDRE Tools](https://github.com/bruvzg/gdsdecomp)（`gdre_tools.exe`，用来编译 `.gd` 为 `.gdc` 并 patch 官方 exe 的 PCK；我们用的是 v2.7.4）。
3. Android 工具：JDK 17、Android build-tools 的 `apksigner.jar` / `zipalign.exe`，以及**你自己的**签名 keystore（仓库不含我们的密钥）。
4. 自测需要一个隔离的 `APPDATA` 目录（里面可以放一份旧版存档副本）；不要指向真实存档目录。

### 目录布局约定

脚本里的相对路径沿用我们的工作目录，把仓库 clone 成 `_update_0.04/` 即可：

```
<工程根>/
  _update_0.04/                 <- 本仓库
    new_mod/  build_pc.sh  ...
    official_pc/逃出地下工厂.exe          （官方 0.04 PC exe，自备）
    official_downloads/MahouEscape-0.04-Android.apk  （官方 0.04 APK，自备）
  game_probe/gdre/gdre_tools.exe         （GDRE Tools）
  game_probe/fakeappdata/                （空目录，作为 GDRE 的 APPDATA）
  apk/tools/...  apk/keystore/<你的>.jks （Android 工具与你的签名密钥）
```

### 1) 编译 18 个脚本（GDRE）

```bash
cd _update_0.04
export APPDATA="$(cygpath -w "$PWD/../game_probe/fakeappdata")"
GDRE="$PWD/../game_probe/gdre/gdre_tools.exe"
: > compile.log
for f in $(find new_mod -type f -name '*.gd' | sort); do
  "$GDRE" --headless --compile="$(cygpath -m "$PWD/$f")" --bytecode=4.5.0-stable --output="$(cygpath -m "$PWD/compiled")" >> compile.log 2>&1
done
grep -aE "COMPILATION ERROR|Parse Error|Compilation complete" compile.log | sort | uniq -c   # 期望 18 个 Compilation complete
```

### 2) PC 版

```bash
bash build_pc.sh compiled "outputs/逃出地下工厂_改版_0.04.exe"
```

`build_pc.sh` 会调用 GDRE 以官方 exe 为底包、替换 18 个 gdc 与 3 个 remap 后输出新 exe（不重新分发官方底包）。

### 3) Android 共存包

```bash
node gdc_to_android.js compiled compiled_android
cp -f compiled/*.remap compiled_android/
py -3 -X utf8 build_apk.py coexist      # 输出 apk_out/unsigned-coexist.apk（替换 18 gdc + 3 remap，索引 4519 -> 4525）
MAHOU_KEYSTORE="/path/to/your.jks" MAHOU_KEYSTORE_PASS="..." MAHOU_KEY_ALIAS="youralias" bash sign_apk.sh
py -3 -X utf8 verify_apks.py
```

`build_apk.py` / `verify_apks.py` 里写死了官方 0.04 底包的 SHA-256、大小、索引条数（4519 → 4525）等校验值；换底包版本需要相应调整。`sign_apk.sh` 需要环境变量 `MAHOU_KEYSTORE`、`MAHOU_KEYSTORE_PASS`，可选 `MAHOU_KEY_ALIAS`、`APK_TOOLS_ROOT`、`JAVA`——**我们的签名 keystore 及其口令不在仓库里**；要分发自己的构建，请用你自己的密钥（已有安装升级需沿用同一签名）。

### 4) 自测（可选）

```bash
py -3 -X utf8 src/make_selftest.py            # 生成 selftest/cosmetic_restraints_selftest.gd
# 用 GDRE 编译 selftest/cosmetic_restraints_selftest.gd 与 selftest/title_screen_selftest.gd 到 selftest/compiled/
# cp -a compiled compiled_selftest；用 selftest/compiled/title_screen_selftest.gdc 覆盖 compiled_selftest/title_screen.gdc
# bash build_pc.sh compiled_selftest outputs/selftest_auto_0.04.exe selftest <selftest gdc 路径>
# APPDATA=<隔离目录> MOONLIGHT_SELFTEST=1 outputs/selftest_auto_0.04.exe --headless --quit-after 3600
```

期望 `[MSTEST] SUMMARY pass=169 fail=0`。详细命令与日志名见 `docs/`。

> 说明：`selftest/title_screen_selftest.gd` 是**测试专用**的入口（带 `MOONLIGHT_SELFTEST` 自动读档钩子），**不要**把它当生产脚本使用；生产源码在 `new_mod/`，不含该钩子。

## 已验证 / 未验证

已验证（对生成官方底包补丁后的成品）：GDRE 编译 18/18；自测 169 PASS / 0 FAIL（隔离存档、真实对局场景 headless）；PC headless 冒烟；PC 窗口冒烟（标题页、读档、F8 控制台、拘束工坊、K9 开关与尾巴实际穿戴）；Android 静态校验（GDC 逐字节一致、未改文件一致、索引、签名）。

未验证：Android 真机/模拟器；K9 前爪/后爪在窗口里逐个点按；K9 收押条例下的完整官方流程；0.04 全部新系统的逐项实机回归；非 Windows 环境构建。详见 `docs/` 各记录的「未覆盖」章节。

## 致谢与来源

- **Nerou2** 与上游贡献者：游戏本体与 0.04 源码（GPL-3.0-only）。
- **月光工坊（[@Annywer](https://github.com/Annywer)）· Moonlight ModForge**：仓库 [Annywer/mahou-shoujo-escape-godot · 分支 `feature/moonlight-modforge`](https://github.com/Annywer/mahou-shoujo-escape-godot/tree/feature/moonlight-modforge)，上游 PR [#3](https://github.com/Nerou2/mahou-shoujo-escape-godot/pull/3)，许可 GPL-3.0-only。本改版沿用其「月光工坊」命名，控制台 F8 双页面板的 **UI 风格与部分素材**借用/参考自月光工坊的 ModForge 面板；**本改版不是基于月光工坊的工程修改而来**（工程基线是官方 0.04 源码 + 我们 0.03-fix4 改版源码）。详见 [`NOTICE.md`](NOTICE.md)。
- **巧琳（[@qiaolin523](https://github.com/qiaolin523)）· gfactory_online04**：**整个修改器页（第一个页签，`trainer.gd` 及其宿主接口）移植自**她的《联机0.4 三合一工具箱》（顺带移植，后由我们适配 0.03-fix4/0.04）；**拘束工坊页只借用了 UI 布局/交互框架**，其目录、内容、可用性判断与状态机均为我们重做。原模块 manifest 未声明 license，已在此署名，详见 [`NOTICE.md`](NOTICE.md)。
- 社区模组作者：**@xinghuozhong**（K9 收押模组，[K9-MOD](https://github.com/xinghuozhong/K9-MOD)）、**@JunnyHUI**（Windows 便携存档、地图标记、屏幕水痕）。
- 独立复核与部分修复由 OpenAI Codex（GPT）协助完成；第三方工具与许可（Godot Engine、GDRE Tools 等）归各自作者。

本仓库由 **chsq-OvO** 维护；非官方改版，与 Nerou2、月光工坊、巧琳及上述作者均无隶属关系。使用与分发时请遵守 GPL-3.0-only 以及上游的素材声明；[`NOTICE.md`](NOTICE.md) 有完整来源清单。
