#!/bin/bash

# ---- CPU (AMD Ryzen via RAPL) ----
CPU_FILE="/sys/class/powercap/intel-rapl:0/energy_uj"

E1=$(cat "$CPU_FILE")
sleep 1
E2=$(cat "$CPU_FILE")

CPU_W=$(awk "BEGIN {printf \"%.1f\", ($E2-$E1)/1000000}")

# ---- GPU (NVIDIA) ----
GPU_W=$(nvidia-smi --query-gpu=power.draw --format=csv,noheader,nounits 2>/dev/null)

# ---- Total ----
TOTAL_W=$(awk "BEGIN {printf \"%.1f\", $CPU_W + $GPU_W}")

echo "CPU  : $CPU_W W"
echo "GPU  : $GPU_W W"
echo "------------------"
echo "TOTAL: $TOTAL_W W"
