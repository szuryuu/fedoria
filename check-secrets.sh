#!/usr/bin/env bash
# Cari rahasia di file repo. Nilainya tidak pernah ditampilkan.
#   ./check-secrets.sh            semua file, termasuk yang belum di-commit
#   ./check-secrets.sh --staged   hanya isi yang akan di-commit
set -uo pipefail
cd -- "$(git rev-parse --show-toplevel)" || exit 2

known='gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|sk-[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16}|AIza[A-Za-z0-9_-]{30,}|xox[baprs]-[A-Za-z0-9-]{10,}|gsk_[A-Za-z0-9]{20,}|hf_[A-Za-z0-9]{20,}|ctx7sk-[A-Za-z0-9-]{10,}|eyJ[A-Za-z0-9_-]{15,}\.[A-Za-z0-9_-]{10,}|-----BEGIN [A-Z ]*PRIVATE KEY'
assign='(api[-_]?key|token|secret|passwd|password)["'\'']?[[:space:]]*[:=][[:space:]]*["'\''][A-Za-z0-9+/_.=-]{16,}["'\'']|(^|[^A-Za-z])key["'\'']?[[:space:]]*[:=][[:space:]]*["'\''][0-9a-f]{32}["'\'']'

args=(-I -n -i -E)
if [[ ${1:-} == --staged ]]; then args+=(--cached); else args+=(--untracked); fi

raw=$(git grep "${args[@]}" -e "$known" -e "$assign" -- ':!check-secrets.sh')
(( $? > 1 )) && { echo 'GAGAL: pemindaian error' >&2; exit 2; }
hits=$(cut -d: -f1,2 <<<"$raw" | sort -u)
if [[ -n $hits ]]; then
  printf 'GAGAL: kemungkinan rahasia di file:baris berikut\n%s\n' "$hits" >&2
  exit 1
fi
echo 'OK: tidak ada pola rahasia yang ditemukan'
