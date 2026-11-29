#!/bin/sh
cd "$(dirname "$0")/.." || exit 1
fail=0
chk(){ out=$(sh offlinemind.sh -q "$1"); printf '%s' "$out" | grep -q "$2" && echo "ok: $1" || { echo "FAIL: $1"; fail=1; }; }
chk "ما هي الخلية" "وحدة البناء"
chk "مجموع زوايا المثلث" "180"
chk "present simple" "Present simple"
chk "نهر النيل" "الدلتا"
exit $fail
