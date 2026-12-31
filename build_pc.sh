#!/bin/bash
# Build the Moonlight-console 0.04 PC EXE by patching the verified official EXE.
# Usage: bash build_pc.sh <compiled_dir> <output.exe> [selftest <selftest_gdc>]
set -euo pipefail
# Resolve every asset relative to this checkout so the project can live under
# any workspace path (including paths containing non-ASCII characters).
BASE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$BASE/.." && pwd)"
ROOT_WIN="$(cygpath -m "$ROOT")"
BASE_WIN="$(cygpath -m "$BASE")"
COMP="${1:?compiled dir}"
OUT="${2:?output exe}"
MODE="${3:-production}"
SELFTEST_GDC="${4:-}"
GDRE="$ROOT/game_probe/gdre/gdre_tools.exe"
OFFICIAL_WIN="$ROOT_WIN/_update_0.04/official_pc/逃出地下工厂.exe"
export APPDATA="$(cygpath -w "$ROOT/game_probe/fakeappdata")"
mkdir -p "$(dirname "$OUT")"
rm -f "$OUT"

patch_one() {
  local src="$1" dest="$2"
  ARGS+=(--patch-file="$src=res://$dest")
}

ARGS=(--headless --pck-patch="$OFFICIAL_WIN")
# 30 official replacements and the new transfer panel. The other three
# additions below include the optional selftest override for the workshop.
for rel in player/body_parts player/player player/inventory player/talent_build \
  factory/command_panel factory/portrait_panel factory/hook_trial factory/struggle_trial \
  factory/foot_placement factory/inventory_bar factory/save_slots factory/pause_menu \
  factory/factory factory/title_screen factory/archive_menu mods/k9/distribution \
  player/escape_progress factory/run_state factory/save_menu factory/talent_menu \
  factory/escape_report factory/save_transfer_test factory/posture_controls \
  factory/gate_rules player/techniques mods/k9/portrait_rules \
  factory/magic_hud factory/worn_grid factory/display_options factory/audio_menu \
  factory/spell_slot; do
  base=$(basename "$rel")
  patch_one "$BASE_WIN/$COMP/$base.gdc" "$rel.gdc"
done
if [ "$MODE" = "selftest" ] && [ -n "$SELFTEST_GDC" ]; then
  patch_one "$SELFTEST_GDC" "factory/cosmetic_restraints.gdc"
else
  patch_one "$BASE_WIN/$COMP/cosmetic_restraints.gdc" "factory/cosmetic_restraints.gdc"
fi
patch_one "$BASE_WIN/$COMP/cosmetic_restraints.gd.remap" "factory/cosmetic_restraints.gd.remap"
patch_one "$BASE_WIN/$COMP/trainer.gdc" "factory/moonlight_console/trainer.gdc"
patch_one "$BASE_WIN/$COMP/trainer.gd.remap" "factory/moonlight_console/trainer.gd.remap"
patch_one "$BASE_WIN/$COMP/console_util.gdc" "factory/moonlight_console/console_util.gdc"
patch_one "$BASE_WIN/$COMP/console_util.gd.remap" "factory/moonlight_console/console_util.gd.remap"
patch_one "$BASE_WIN/$COMP/save_transfer_test.gd.remap" "factory/save_transfer_test.gd.remap"
ARGS+=(--embed="$OFFICIAL_WIN" "--output=$OUT")
"$GDRE" "${ARGS[@]}" > "$BASE/logs/patch_pc.log" 2>&1
tr '\r' '\n' < "$BASE/logs/patch_pc.log" | grep -Ei 'Patched PCK|ERROR' | grep -v certificate | tail -4
ls -la "$OUT"
