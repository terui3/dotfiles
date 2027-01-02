#!/usr/bin/env bash
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
(( EUID != 0 )) || { echo "Run as non-root user" >&2; exit 1; }

# コメントと空行を除いて読み込む
read_list() { sed -e 's/#.*//' "$1" | awk 'NF {print $1}'; }

# 公式リポジトリ (core, extra)
mapfile -t PKGS < <(read_list "$REPO/install_arch/packages.txt")
(( ${#PKGS[@]} )) || { echo "empty packages.txt" >&2; exit 1; }
sudo pacman -Syu --needed "${PKGS[@]}"
