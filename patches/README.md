# 上游 0.04 补丁与逐字节验证

基线为 Nerou2/mahou-shoujo-escape-godot 的 tag `0.04`，提交 `cf290934b2933574468485ffbbedd488642956ed`。补丁从上游同路径脚本的 LF 副本生成，路径相对于游戏工程根目录。仅包含生产 GDScript，自测入口与构建工具单独维护。

- [changed-official-30.patch](changed-official-30.patch) 修改 30 个已有文件。`factory/factory.gd` 和 `factory/title_screen.gd` 沿用早期 GDRE 反编译稿合并的写法，差异包含格式变化。
- [new-files-4.patch](new-files-4.patch) 新增 4 个文件。`factory/save_transfer_test.gd` 是存档管理 2.0 面板，保留原资源路径。`factory/cosmetic_restraints.gd` 含月光工坊、修改器、预设与 K9 三行联动。导入、导出自动选择文件框，日志和诊断默认折叠。编号档覆盖会明确提示无备份，可直接确认。
- [完整改动说明](../docs/0.04_完整改动说明.md) 按功能和脚本列出分工。[存档管理说明](../docs/0.04_存档导入导出与多槽位说明.md) 说明覆盖、恢复和永久删除的边界。

## 应用与验证

在本仓库根目录打开 Git Bash，设置 `UPSTREAM` 指向解压后的官方 0.04 源码根目录，`PYTHON` 指向 Python 3 可执行文件。下面的命令在新的临时目录操作，保留上游原件。仅规范化参与比较的上游文件，保留其余工程内容。使用 LF 补丁，禁止应用时自动修正空白。

```bash
set -euo pipefail
: "${UPSTREAM:?请设置上游源码目录}" "${PYTHON:?请设置 Python 路径}"
mod="$PWD"
work="$(mktemp -d)"
cp -R "$UPSTREAM"/. "$work"/
"$PYTHON" - "$work" <<'PY'
from pathlib import Path
import sys
root = Path(sys.argv[1])
paths = [p.relative_to("new_mod") for p in Path("new_mod").rglob("*.gd")]
existing = [root / p for p in paths if (root / p).is_file()]
assert len(paths) == 34 and len(existing) == 30
for p in existing:
    p.write_bytes(p.read_bytes().replace(b"\r\n", b"\n"))
PY
(
  cd "$work"
  patches=("$mod/patches/changed-official-30.patch" "$mod/patches/new-files-4.patch")
  git -c core.autocrlf=false apply --check --whitespace=nowarn "${patches[@]}"
  git -c core.autocrlf=false apply --whitespace=nowarn "${patches[@]}"
)
count=0
while IFS= read -r -d '' file; do
  cmp "$file" "$work/${file#new_mod/}"
  count=$((count + 1))
done < <(find new_mod -type f -name '*.gd' -print0)
test "$count" -eq 34
printf '逐字节一致 %s/34\n' "$count"
```

## 文件清单

行数按 LF 统计。新增、删除两列按补丁行计算，替换一行同时计入两列。

### 修改官方脚本

| 文件 | 上游行数 | 改版行数 | 新增 | 删除 |
|---|---:|---:|---:|---:|
| `factory/archive_menu.gd` | 923 | 1022 | +104 | −5 |
| `factory/audio_menu.gd` | 482 | 541 | +59 | −0 |
| `factory/command_panel.gd` | 855 | 1115 | +288 | −28 |
| `factory/display_options.gd` | 203 | 219 | +16 | −0 |
| `factory/escape_report.gd` | 552 | 554 | +3 | −1 |
| `factory/factory.gd` | 1375 | 1483 | +417 | −309 |
| `factory/foot_placement.gd` | 71 | 71 | +1 | −1 |
| `factory/gate_rules.gd` | 143 | 146 | +5 | −2 |
| `factory/hook_trial.gd` | 689 | 691 | +5 | −3 |
| `factory/inventory_bar.gd` | 897 | 918 | +26 | −5 |
| `factory/magic_hud.gd` | 606 | 675 | +80 | −11 |
| `factory/pause_menu.gd` | 669 | 741 | +83 | −11 |
| `factory/portrait_panel.gd` | 1000 | 1117 | +124 | −7 |
| `factory/posture_controls.gd` | 198 | 197 | +8 | −9 |
| `factory/run_state.gd` | 1021 | 1024 | +7 | −4 |
| `factory/save_menu.gd` | 583 | 586 | +4 | −1 |
| `factory/save_slots.gd` | 682 | 683 | +4 | −3 |
| `factory/spell_slot.gd` | 214 | 236 | +26 | −4 |
| `factory/struggle_trial.gd` | 1098 | 1097 | +1 | −2 |
| `factory/talent_menu.gd` | 737 | 954 | +224 | −7 |
| `factory/title_screen.gd` | 799 | 837 | +460 | −422 |
| `factory/worn_grid.gd` | 329 | 419 | +92 | −2 |
| `mods/k9/distribution.gd` | 141 | 248 | +124 | −17 |
| `mods/k9/portrait_rules.gd` | 64 | 66 | +3 | −1 |
| `player/body_parts.gd` | 1903 | 2000 | +101 | −4 |
| `player/escape_progress.gd` | 469 | 604 | +157 | −22 |
| `player/inventory.gd` | 406 | 413 | +9 | −2 |
| `player/player.gd` | 2972 | 3044 | +83 | −11 |
| `player/talent_build.gd` | 348 | 348 | +10 | −10 |
| `player/techniques.gd` | 367 | 367 | +1 | −1 |

### 新增脚本

| 文件 | 上游行数 | 改版行数 | 新增 | 删除 |
|---|---:|---:|---:|---:|
| `factory/cosmetic_restraints.gd` | 0 | 2290 | +2290 | −0 |
| `factory/moonlight_console/console_util.gd` | 0 | 115 | +115 | −0 |
| `factory/moonlight_console/trainer.gd` | 0 | 1305 | +1305 | −0 |
| `factory/save_transfer_test.gd` | 0 | 1506 | +1506 | −0 |
