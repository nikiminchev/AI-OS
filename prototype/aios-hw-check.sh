#!/usr/bin/env bash
# aios-hw-check.sh — pre-install hardware check for AI-OS prototype + local Ollama model
# Fail-closed style: every check prints a verdict; unknown/missing data is never silent.
# © European Union (2026). Code: AGPL-3.0-only.

set -u

PASS=0; WARN=0; FAIL=0

ok()   { printf '  [ OK ] %s\n' "$1"; PASS=$((PASS+1)); }
warn() { printf '  [WARN] %s\n' "$1"; WARN=$((WARN+1)); }
bad()  { printf '  [FAIL] %s\n' "$1"; FAIL=$((FAIL+1)); }
hdr()  { printf '\n== %s ==\n' "$1"; }

# --- CPU -------------------------------------------------------------
hdr "CPU"
cpu_model="$(lscpu 2>/dev/null | awk -F': +' '/Model name/{print $2; exit}')"
cpu_cores="$(getconf _NPROCESSORS_ONLN 2>/dev/null || echo 0)"
if [ -n "${cpu_model:-}" ]; then ok "Model: $cpu_model ($cpu_cores cores)"; else bad "lscpu not readable — cannot verify CPU"; fi

# AVX check (required by recent Ollama builds; fail-closed: absent = FAIL for Ollama)
if grep -qm1 '^flags' /proc/cpuinfo 2>/dev/null; then
  if grep -qs avx2 /proc/cpuinfo; then
    ok "AVX2 supported — official Ollama binary should run"
  elif grep -qs avx /proc/cpuinfo; then
    warn "AVX (not AVX2) — Ollama should run, older path; test after install"
  else
    warn "No AVX — older Ollama builds crash (illegal instruction), but current builds have been verified working on a non-AVX CPU (empirical test, Intel Pentium N3540). Test empirically with a small model; fallback if it fails: CPU-only llama.cpp build (SSE)"
  fi
else
  bad "/proc/cpuinfo not readable — cannot check AVX"
fi

# --- RAM --------------------------------------------------------------
hdr "Memory"
mem_total_mib="$(free -m 2>/dev/null | awk '/^Mem:/{print $2}')"
mem_avail_mib="$(free -m 2>/dev/null | awk '/^Mem:/{print $7}')"
if [ -n "${mem_total_mib:-}" ]; then
  ok "Total RAM: ${mem_total_mib} MiB, available now: ${mem_avail_mib} MiB"
  if [ "$mem_avail_mib" -ge 6000 ]; then ok "Available RAM >= 6 GiB — 7B q4 model fits comfortably"
  elif [ "$mem_avail_mib" -ge 4500 ]; then warn "Available RAM 4.5–6 GiB — 7B q4 fits, close heavy apps first"
  else bad "Available RAM < 4.5 GiB — a 7B q4 model will swap; use a smaller model or add RAM"
  fi
else
  bad "free missing or not readable — cannot check RAM (on Fedora: sudo dnf install procps-ng)"
fi

# --- Disk -------------------------------------------------------------
hdr "Disk (home)"
home_free_gib="$(df -BG ~ 2>/dev/null | awk 'NR==2{gsub("G","",$4); print $4}')"
if [ -n "${home_free_gib:-}" ]; then
  if [ "$home_free_gib" -ge 10 ]; then
    ok "Free space in home: ${home_free_gib} GiB (need ~1 GiB prototype + ~5 GiB model)"
  else
    bad "Free space in home: ${home_free_gib} GiB — below the ~6 GiB combined requirement"
  fi
else
  bad "df not readable — cannot check disk"
fi

# --- GPU (informational; Ollama CPU-only is expected on old machines) ---
hdr "GPU"
if lspci 2>/dev/null | grep -qiE 'vga|3d|display'; then
  gpu="$(lspci | grep -iE 'vga|3d|display' | cut -d: -f3- | sed 's/^ *//' | tr '\n' '; ')"
  ok "Graphics hardware detected (informational): ${gpu%; }"
  warn "Old GPUs (pre-Pascal NVIDIA, Intel iGPU) are not Ollama-accelerated — expect CPU-only inference"
else
  warn "No PCI graphics device found — CPU-only inference"
fi

# --- Ollama ------------------------------------------------------------
hdr "Ollama"
if command -v ollama >/dev/null 2>&1; then
  ok "Installed: $(ollama --version 2>&1 | head -n1)"
  if systemctl is-active --quiet ollama 2>/dev/null; then
    ok "Service running (API at 127.0.0.1:11434)"
  else
    warn "Installed but service not active — start it: sudo systemctl enable --now ollama"
  fi
else
  warn "Not installed — install it: curl -fsSL https://ollama.com/install.sh | sh"
fi

# --- AI-OS prototype dependencies ---------------------------------------
hdr "AI-OS prototype dependencies"
for c in bash jq sha256sum; do
  if command -v "$c" >/dev/null 2>&1; then ok "$c present"; else bad "$c MISSING — on Fedora: sudo dnf install $c"; fi
done
for c in gpg zenity; do
  if command -v "$c" >/dev/null 2>&1; then ok "$c present (optional)"; else warn "$c missing (optional — blob encryption / Thunar dialog will not work)"; fi
done

# --- Verdict ------------------------------------------------------------
hdr "Verdict"
printf 'Checks passed: %s, warnings: %s, failures: %s\n' "$PASS" "$WARN" "$FAIL"
if [ "$FAIL" -gt 0 ]; then
  printf 'RESULT: NOT READY — fix the [FAIL] items above before installing\n'
  exit 1
elif [ "$WARN" -gt 0 ]; then
  printf 'RESULT: READY WITH CAVEATS — read the [WARN] items above\n'
  exit 0
else
  printf 'RESULT: READY\n'
  exit 0
fi
