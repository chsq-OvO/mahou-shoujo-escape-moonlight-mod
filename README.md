# 逃出地下工厂_改版_0.04

> **0.05 已发布**：改版已跟进官方 0.05fix（含 0.04 老存档导入、0.05 新拘束具），源码与下载见新仓库 [chsq-OvO/mahou-shoujo-escape-moonlight-mod-0.05](https://github.com/chsq-OvO/mahou-shoujo-escape-moonlight-mod-0.05)。本仓库保留 0.04 版本源码与记录。

《魔法少女又白给了 · 逃出地下工厂》的非官方改版源码。工程以 [Nerou2 的官方 0.04](https://github.com/Nerou2/mahou-shoujo-escape-godot/tree/cf290934b2933574468485ffbbedd488642956ed) 为基线，沿用 0.03-fix4 改版的手机界面和工坊，现已合入存档管理与多槽位。版本仍为 **0.04**。仓库提供源码、自测、构建脚本、补丁和文档，运行时需自备官方底包。

- [存档导入导出与多槽位说明](docs/0.04_存档导入导出与多槽位说明.md) 介绍如何换设备、恢复个人档和安全清理槽位。
- [完整改动说明](docs/0.04_完整改动说明.md) 汇总相对官方版的功能、34 个脚本的分工与移植来源。
- [纯外观 K9 更新记录（2026-12-30）](docs/0.04_K9外观层更新记录-20261230.md) 说明外观 K9 的行为、代码改动、验证与当次安卓共存包哈希。
- [纯外观 K9 并入 12-31 版记录（2026-12-31）](docs/0.04_纯外观K9并入12-31版记录-20261231.md) 说明与厂里 DS 12-31 更新合并后的 34 个脚本、PC/安卓包哈希与验证。
- [补丁清单与验证方法](patches/README.md) 提供逐文件行数、应用命令和逐字节比较步骤。

## 存档管理

标题页点击顶部档案名切换槽位，菜单项显示等级和当前标记。点击「菜单」→「存档管理」，可用系统文件选择器或 FileDialog 导出、导入 ZIP。每次只转移一个槽位的局外养成文件。**ZIP 不包含正在进行的对局。**

| 槽位 | 导出 | 导入覆盖 | 删除 | 内部备份 |
|---|---|---|---|---|
| 个人档（0） | 可 | 可 | 不可 | 覆盖前只保留上一版 |
| 预设档（1） | 可 | 不可 | 不可 | 无，可正常游玩 |
| 槽位 2–4 | 可 | 可 | 永久删除 | 覆盖、删除均无备份 |

共 5 个档案位置。导入默认新建，优先使用 2–4 中最小的空闲编号。满槽后禁用新建，可选择覆盖，或取消后先导出并删除不需要的编号档。旧版超出范围的目录保留在原处。预设档不出现在覆盖或删除列表。

个人档上一版保存在 `user://save_backups/personal_previous/`。在「管理槽位…」旁点「恢复个人档上一版本…」。恢复会覆盖当前个人档，备份本身不变。**恢复、覆盖和删除前请先导出。** 永久删除还会移除归属明确的局内存档及其 `.bak` 文件。删除当前槽位后切回个人档。

跨改版存档里的未知内容不会被删除：本版在导入前提示无法识别的仓库物品、抽取记录和技能录像带；能读取的存档仍可导入。未知仓库物品和持有的未知技能录像带都归入仓库的「未知物品包」，点击即可查看数量；本版没有这些物品的资料，因此清单直接显示存档中的代码名称（原始 id），不维护第三方名称表。这些内容在本版本不可携带或使用；未知技能只在导入提示和这份清单里出现，不额外占用技能界面。回到原版本后这些数据仍可继续使用。

这项跨改版兼容是**实验性的预防补丁**，面向其他改版可能往抽卡仓库加入的新物品和新技能。目前已知的案例只有月光工坊的抽卡仓库：它把若干原本在局内出现的道具放进了抽卡/仓库名单，看上去像“新道具”。若以后真有改版加入全新物品或系统，这个实验性补丁能起多大作用还不确定。

以上导出/导入与兼容只针对局外成长档。**局内存档不参与导出/导入，也不做跨游戏版本或跨改版的迁移兼容**（删除编号档时清理归属它的局内存档只是清理）；升级后旧局内存档能否读取由游戏版本本身决定。

## 其他改动

- 在对局中按 F8 或点暂停菜单的「✦ 月光工坊（F8）」打开控制台。修改器提供 31 项功能及淫纹状态、抽奖币、无限火力三张附加卡。抽奖币支持每次 +100 或清空，内存和所属槽位的文件同步更新。
- 拘束工坊有 32 个基础行，开启 K9 收押后增至 35 行（真实层与纯外观层都有 K9）。K9 前爪、后爪、尾巴三行联动：点任一行「戴上」一次戴齐三件，在身期间前爪/后爪锁定、只允许更换尾巴，任一行「卸下」三件一起卸（强制卸除，无视锁）。纯外观层的 K9 会让角色真的按 K9 姿势活动：有后爪时不能站立，可坐/蹲/爬行/趴下，摔倒直接趴下；手和脚仍可使用道具（不套用 K9 的手/脚接触禁用与手容量），爬行不套用 K9 的 ÷6/÷12 减速（仍按普通仰卧 0.25 倍移动）；其余 K9 规则照旧（禁穿全身衣与铁男装束、FREE_HANDS/FREE_FEET 门禁、趴下时不能抓取物品等）。K9 收押结局与巡逻收押事件链仍只认真实身体上的 K9。支持真实生效、纯外观按槽拦截、搜索、批量操作和三个自存预设。工坊戴上的 K9 三件套（任一层）也会挂载 K9 独立立绘（即使本局未选 K9 收押条例）。
- 支持触屏布局、立绘放大和转向、局内八格背包、腿环两格储物以及魔法弹和枪械自动对准。自动对准除巡逻单位外也会锁定绊线、红外线的可见端点（只瞄准端点；已拆除或触发冷却中的线不再入选）。移除标题和暂停菜单的郊狼配对入口。保留官方 0.04 社区模组及其他游戏系统。
- 手机端默认启用「技能与装备对调」界面：技能/法术按钮移到右列上部，装备图标与状态显示移到底部，右下选定部位拘束区保持原位；PC 默认使用原版界面。标题页与暂停菜单的「设置 → 画面 → 界面布局」可在新版对调 / 原版界面之间切换，选择保存在 `display.cfg`，暂停中切换会立即生效。
- 右列技能栏按携带数量铺满：5 个法术以内竖排一列（放不满时居中，允许留空），6 个起最多两列；单数时最后一个技能横跨两格占满整行，图标随格子等比缩放。技能顺序沿用原版的拖拽换位（存 `spell_bar.cfg`）；「天赋与法术」页底部新增「技能栏顺序」按钮，点开后可在一个与局内右侧技能栏同尺寸的预览里直接拖动换位，保存后局内直接沿用。

## 审核与来源

`new_mod/` 保持游戏内相对路径，可按路径覆盖上游 0.04 源码树。也可在 LF 化的上游副本依次应用 [30 个官方文件修改](patches/changed-official-30.patch) 和 [4 个新增文件](patches/new-files-4.patch)。两种方式应得到逐字节一致的 34 个脚本。`factory/save_transfer_test.gd` 是正式存档管理面板，保留验收时使用的资源名。

正式名称为「逃出地下工厂_改版_0.04」。Android 共存包使用 `org.mahou.escape.modpack` 和「地下工厂改版」。覆盖安装须沿用相同签名。`factory/cosmetic_restraints.gd` 顶部的 `SOURCE_REPOSITORY` 指向本仓库，供离线核对来源，不触发联网。随包 `SOURCE.txt` 可用于核对具体发布版本。[历史开发记录](docs/) 中的编译数量、自测结果及成品信息仅对应各自记录的版本。

## 分发说明（先看这条）

**本仓库只发布改动内容（源码、脚本、文档），不发布游戏本体，也不发布改版成品 exe / APK。** 改版的 exe / APK 内打包了官方游戏素材（立绘、音频、字体、文本等），而这些素材**不在 GPL 范围内、上游也不另行授予再分发许可**（见上游 [ASSET_RIGHTS.md](https://github.com/Nerou2/mahou-shoujo-escape-godot/blob/0.04/ASSET_RIGHTS.md)）。想运行改版，请先从[上游 Releases](https://github.com/Nerou2/mahou-shoujo-escape-godot/releases) 获取正版 0.04，再按本文「从源码构建」用官方底包 + 本仓库的源码/脚本自行构建。

## 许可（重要）

- **本仓库的代码**（我们改动/新增的 GDScript、测试、构建脚本、文档）按 **GNU GPL 第 3 版，仅此版本（GPL-3.0-only）** 发布；全文见 [`LICENSE`](LICENSE)。无任何担保。
- **上游游戏代码**版权归 Nerou2 及贡献者所有（Copyright (c) 2026 Nerou2）；上游的源代码、测试、构建脚本同为 `GPL-3.0-only`（见上游 [LICENSE](https://github.com/Nerou2/mahou-shoujo-escape-godot/blob/0.04/LICENSE)）。本仓库的修改文件是上游 0.04 对应文件的衍生作品。
- **游戏素材不在 GPL 范围内。** 立绘、头像、图标、场景、模型、动画、音乐、角色语音、音效、字体、台词、剧情等非代码内容（包括代码文件中嵌入的台词/剧情）不在代码许可内；上游 [ASSET_RIGHTS.md](https://github.com/Nerou2/mahou-shoujo-escape-godot/blob/0.04/ASSET_RIGHTS.md) 说明公开仓库与游戏下载**不另行授予**这些素材的复制、修改、再分发或商用许可。
  - 因此本仓库**不包含**任何美术/音频/字体/素材文件、游戏截图或官方 exe/apk；要运行改版请自行从上游 Releases 获取 0.04 正版。
- 第三方代码与素材保留其原有版权和许可；见 [`NOTICE.md`](NOTICE.md)。

## 从源码构建

下列命令用于 Windows 11 的 Git Bash，按顺序在同一个会话执行。工具环境为 Python 3.13、Node.js 24（支持 Zstandard）、GDRE Tools v2.7.4（Godot 4.7.2，字节码 4.5.0-stable）、JDK 17 和 Android build-tools。将仓库目录命名为 `_update_0.04`，在该目录中打开 Git Bash。

```text
<工程根>/
  _update_0.04/
    new_mod/  selftest/  src/  patches/  docs/
    official_pc/逃出地下工厂.exe
    official_downloads/MahouEscape-0.04-Android.apk
  game_probe/gdre/gdre_tools.exe
  apk/tools/                     Android 工具，可由环境变量指定
```

### 1. 编译 34 个生产脚本并生成 4 个 remap

先将环境变量 `PYTHON` 设为 Python 3 解释器的绝对路径。下列命令使用独立的编译目录和日志目录。若已有旧构建，请先移走旧 GDC，避免将旧字节码误作本次产物。`patches/README.md` 列出完整清单。

```bash
set -euo pipefail
: "${PYTHON:?请设置 Python 可执行文件的绝对路径}"
mkdir -p compiled logs outputs ../game_probe/fakeappdata
export APPDATA="$(cygpath -w "$PWD/../game_probe/fakeappdata")"
GDRE="$PWD/../game_probe/gdre/gdre_tools.exe"
compile_gd() {
  "$GDRE" --headless --compile="$(cygpath -m "$PWD/$1")" \
    --bytecode=4.5.0-stable --output="$(cygpath -m "$PWD/$2")"
}
mapfile -t scripts < <(find new_mod -type f -name '*.gd' | sort)
test "${#scripts[@]}" -eq 34
: > logs/compile.log
for f in "${scripts[@]}"; do
  compile_gd "$f" compiled >> logs/compile.log 2>&1
  test -s "compiled/$(basename "$f" .gd).gdc"
done
test "$(grep -ao 'Compilation complete' logs/compile.log | wc -l)" -eq 34
for rel in factory/cosmetic_restraints factory/moonlight_console/trainer \
           factory/moonlight_console/console_util factory/save_transfer_test; do
  printf '[remap]\n\npath="res://%s.gdc"\n' "$rel" > "compiled/${rel##*/}.gd.remap"
done
```

### 2. Android 共存包

仓库版 `sign_apk.sh` 从环境变量读取 `MAHOU_KEYSTORE` 和 `MAHOU_KEYSTORE_PASS`，可通过 `MAHOU_KEY_ALIAS`、`APK_TOOLS_ROOT`、`JAVA`、`ANDROID_BT` 配置别名和工具。请在本机私下设置凭据，仓库不提供密钥。使用自己的签名无法直接覆盖签名不同的已安装包。

```bash
node gdc_to_android.js compiled compiled_android
cp -f compiled/*.gd.remap compiled_android/
"$PYTHON" -B -X utf8 build_apk.py coexist
bash sign_apk.sh
"$PYTHON" -B -X utf8 verify_apks.py
```

转换器会重建 `compiled_android/`，因此 remap 要在转换后复制。构建以官方 4519 项 sparse 索引为基准，替换 30 个 GDC，新增 4 个 GDC 和 4 个 remap，合计 **4527 项**。`apk_out/unsigned-coexist.apk` 和 `apk_out/final-coexist.apk` 均须通过 CRC、文件集合、索引、34 个字节码文件、4 个 remap、官方未改条目、包名和标签核对。签名验证另见 `sign_apk.sh` 的 apksigner 输出。

### 3. PC 正式版

```bash
bash build_pc.sh compiled "outputs/逃出地下工厂_改版_0.04.exe"
cp logs/patch_pc.log logs/patch_pc_production.log
```

脚本把 34 个 GDC 和 4 个 remap 写入官方 PC 程序的 PCK。每次调用都会覆盖 `logs/patch_pc.log`，请将生产和自测日志分开保留。

### 4. 隔离自测

`src/make_selftest.py` 将 `selftest/tests.gd` 附到工坊宿主。测试标题页保留正式版档案菜单，在设置 `MOONLIGHT_SELFTEST` 时自动读取第 1 个局内存档。请提前在隔离目录 `selftest_appdata/` 中准备可读的局内存档副本及对应养成档。测试程序所在目录也可能优先使用便携 `Saves/`，请确保该目录没有真实存档。抽奖币检查会写入当前对局所属档案。

```bash
"$PYTHON" -B -X utf8 src/make_selftest.py
mkdir -p selftest/compiled compiled_selftest
compile_gd selftest/cosmetic_restraints_selftest.gd selftest/compiled
compile_gd selftest/title_screen_selftest.gd selftest/compiled
cp -f compiled/*.gdc compiled/*.gd.remap compiled_selftest/
cp -f selftest/compiled/title_screen_selftest.gdc compiled_selftest/title_screen.gdc
bash build_pc.sh compiled_selftest outputs/selftest_auto_0.04.exe selftest \
  "$(cygpath -m "$PWD/selftest/compiled/cosmetic_restraints_selftest.gdc")"
APPDATA="$(cygpath -w "$PWD/selftest_appdata")" MOONLIGHT_SELFTEST=1 \
  ./outputs/selftest_auto_0.04.exe --headless --quit-after 3600 > logs/selftest_0.04_auto.log 2>&1
grep -aF '[MSTEST] SUMMARY pass=213 fail=0' logs/selftest_0.04_auto.log
```

**验收目标为 213 项通过、0 项失败**，同时检查日志中无 `SCRIPT ERROR` 或 `Invalid call`。抽奖币路径、读取和还原均按 `_live_slot()` 获取的槽位进行。自测入口仅用于测试程序。正式程序还需单独冒烟检查标题页切档、存档管理、读档、F8、K9 与触屏入口。Android 系统文件选择器、授权及 ZIP 读回需要在设备上确认。

## 致谢与来源

- **Nerou2** 与上游贡献者：游戏本体与 0.04 源码（GPL-3.0-only）。
- **月光工坊（[@Annywer](https://github.com/Annywer)）· Moonlight ModForge**：仓库 [Annywer/mahou-shoujo-escape-godot · 分支 `feature/moonlight-modforge`](https://github.com/Annywer/mahou-shoujo-escape-godot/tree/feature/moonlight-modforge)，上游 PR [#3](https://github.com/Nerou2/mahou-shoujo-escape-godot/pull/3)，许可 GPL-3.0-only。本改版沿用其「月光工坊」命名，控制台 F8 双页面板的 **UI 风格与部分素材**借用/参考自月光工坊的 ModForge 面板；**本改版不是基于月光工坊的工程修改而来**（工程基线是官方 0.04 源码 + 我们 0.03-fix4 改版源码）。详见 [`NOTICE.md`](NOTICE.md)。
- **巧琳（[@qiaolin523](https://github.com/qiaolin523)）· gfactory_online04**：**整个修改器页（第一个页签，`trainer.gd` 及其宿主接口）移植自**她的《联机0.4 三合一工具箱》（顺带移植，后由我们适配 0.03-fix4/0.04）；**拘束工坊页只借用了 UI 布局/交互框架**，其目录、内容、可用性判断与状态机均为我们重做。原模块 manifest 未声明 license，已在此署名，详见 [`NOTICE.md`](NOTICE.md)。
- 社区模组作者：**@xinghuozhong**（K9 收押模组，[K9-MOD](https://github.com/xinghuozhong/K9-MOD)）、**@JunnyHUI**（Windows 便携存档、地图标记、屏幕水痕）。
- 独立复核与部分修复由 OpenAI Codex（GPT）协助完成；第三方工具与许可（Godot Engine、GDRE Tools 等）归各自作者。

本仓库由 **chsq-OvO** 维护；非官方改版，与 Nerou2、月光工坊、巧琳及上述作者均无隶属关系。使用与分发时请遵守 GPL-3.0-only 以及上游的素材声明；[`NOTICE.md`](NOTICE.md) 有完整来源清单。
