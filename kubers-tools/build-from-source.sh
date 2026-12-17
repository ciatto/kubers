#!/usr/bin/env bash
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
missing=()
for c in cargo rustc cc c++ cmake pkg-config protoc; do
  if ! command -v "$c" >/dev/null 2>&1; then missing+=("$c"); fi
done
for p in project/Cargo.toml project/Cargo.lock project/Xline/Xline/Cargo.toml project/Xline/Xline/Cargo.lock; do
  [[ -f "$root/$p" ]] || missing+=("$p")
done
if [[ "$(uname -s)" != Linux || "$(uname -m)" != x86_64 ]]; then
  missing+=("Linux amd64 (use uma VM compatível)")
fi
if (( ${#missing[@]} )); then
  printf 'Pré-requisito ausente: %s\n' "${missing[@]}" >&2
  exit 2
fi
if [[ "${1:-}" == --check && "$#" == 1 ]]; then
  printf '%s\n' "Pré-requisitos básicos encontrados; o build ainda não foi executado."
  exit 0
fi
if (( "$#" > 1 )) || [[ "${1:-}" == -* ]]; then
  printf 'Uso: %s [--check | NOVO_DIRETORIO_DE_SAIDA]\n' "$0" >&2
  exit 64
fi
out="${1:-$root/../kubers-build-$(date -u +%Y%m%dT%H%M%SZ)}"
mkdir -- "$out"
out="$(cd -- "$out" && pwd -P)"
cargo build --manifest-path "$root/project/Cargo.toml" --target-dir "$out/rk8s" --release --locked -p rks -p rkl
cargo build --manifest-path "$root/project/Xline/Xline/Cargo.toml" --target-dir "$out/xline" --release --locked -p xline --bin xline
for b in rk8s/release/rks rk8s/release/rkl xline/release/xline; do
  test -x "$out/$b"
done
(cd "$out"; sha256sum rk8s/release/rks rk8s/release/rkl xline/release/xline > SHA256SUMS)
printf 'Build concluído em %s. Nenhum serviço foi instalado.\n' "$out"
