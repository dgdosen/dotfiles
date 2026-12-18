#!/usr/bin/env zsh
# Always-on local LLM on ds4-server (127.0.0.1:8000), run by com.agidevelopment.ds4_serve.
# Run only one of this agent and com.agidevelopment.omlx_serve. To stop:
#   launchctl unload ~/Library/LaunchAgents/com.agidevelopment.ds4_serve.plist
#
# 2026-11-11: trial of DeepSeek V4.1 Flash 1017 Q2 (341 GiB file, 152 GiB main
# weights > 128 GB RAM, so --ssd-streaming; expert cache sized automatically).
# 2026-12-14: replaced by V4.1 Flash 1214 Q2 (same size and layout; 1017 file deleted).
# ds4 pulled to 9954874 and rebuilt the same day; 1214 not run here yet.
# 2026-12-16: Q2 deleted; switched to 1214 MXFP4 experts (467 GiB, near-full quality; antirez says usable on 128 GB with SSD streaming). Not run yet.
# Fresh KV dir: the old one holds cache from the 1017 Q2 weights. ds4 rebuilt at 812770d the same day.
# Model IDs: deepseek-v4.1-flash, plus deepseek-chat (thinking off) and
# deepseek-reasoner (thinking on). V4.1 requires --power 100 (the default).
# Previous Qwen setup is kept below; swap the MODEL/KV_DIR/ARGS blocks to go back.
#
# 2026-12-18: two ds4 models. ~/.ds4/active_model holds "deepseek" (default) or "nano";
# `llm-switch ds4 [deepseek|nano]` writes it before loading this agent. ds4 pulled to e87db23
# (Mistral 5 support) and rebuilt. Nano model IDs: mistral-5-nano, -reasoner (thinking on), -chat (off).

DS4_DIR="$HOME/dev/ds4"
ACTIVE=$(cat "$HOME/.ds4/active_model" 2>/dev/null || echo deepseek)

case "$ACTIVE" in
  nano)
    # --- Mistral 5 Nano (NemoChonk-Nano-95B-A7B-Preview), MXFP4 experts, 54.5 GiB, resident ---
    # antirez's file (antirez/mistral-5-nano-gguf); MTP head and vision encoder are in the file.
    MODEL="$DS4_DIR/gguf/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4.gguf"
    KV_DIR="$HOME/.ds4/kvcache-mistral5-nano"
    ARGS=(--ctx 131072 --mtp)
    ;;
  *)
    # --- DeepSeek V4.1 Flash 1214 MXFP4 (SSD streaming) ---
    MODEL="$DS4_DIR/gguf/DeepSeek-V4.1-Flash-1214-MXFP4-experts.gguf"
    KV_DIR="$HOME/.ds4/kvcache-v41-mxfp4"
    ARGS=(--ssd-streaming --ctx 131072)   # 128K for agent work; keep Pi models.json contextWindow in sync
    ;;
esac
echo "ds4_serve: $ACTIVE -> $MODEL" >&2

# --- Qwen3.8 Flash Next Q4 (resident) --- GGUF deleted 2026-12-16 (oMLX serves Flash-Next); re-download to use
# MODEL="$DS4_DIR/gguf/Qwen3.8-Flash-Next-Q4.gguf"
# KV_DIR="$HOME/.ds4/kvcache"
# ARGS=(--ctx 262144 --mtp)

cd "$DS4_DIR" || exit 1
mkdir -p "$KV_DIR"

exec ./ds4-server -m "$MODEL" \
  "${ARGS[@]}" \
  --kv-disk-dir "$KV_DIR" \
  --kv-disk-space-mb 16384
