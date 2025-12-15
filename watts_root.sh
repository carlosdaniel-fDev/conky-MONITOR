#!/bin/bash

CPU_FILE="/sys/class/powercap/intel-rapl:0/energy_uj"
OUT_DIR="/tmp"

CPU_W="0.0"

if [ -r "$CPU_FILE" ]; then
    E1=$(cat "$CPU_FILE")
    sleep 1
    E2=$(cat "$CPU_FILE")
    CPU_W=$(awk "BEGIN {printf \"%.1f\", ($E2-$E1)/1000000}")
fi

GPU_W=$(nvidia-smi --query-gpu=power.draw --format=csv,noheader,nounits 2>/dev/null)
GPU_W=${GPU_W:-0}

TOTAL_W=$(awk "BEGIN {printf \"%.1f\", $CPU_W + $GPU_W}")

echo "$CPU_W W"   > "$OUT_DIR/cpu_watts"
echo "$GPU_W W"   > "$OUT_DIR/gpu_watts"
echo "$TOTAL_W W" > "$OUT_DIR/total_watts"

chmod 644 "$OUT_DIR/"*_watts

