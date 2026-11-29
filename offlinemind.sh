#!/bin/sh
# OfflineMind - مساعد مذاكرة أولى إعدادي. POSIX sh + awk. بدون API وبدون إنترنت.
D=$(cd "$(dirname "$0")" && pwd); KB="$D/kb"
CTX="${TMPDIR:-/tmp}/om_ctx.$$"; : > "$CTX"
trap 'rm -f "$CTX"' EXIT INT TERM
say(){ printf '%s\n' "$*"; }
load(){ f="$1"; [ -f "$f" ] || { say "ملف غير موجود: $f"; return 1; }
  case "$f" in
    *.pdf|*.PDF) command -v pdftotext >/dev/null && pdftotext -layout "$f" - >>"$CTX" || say "محتاج pdftotext (poppler)";;
    *.png|*.jpg|*.jpeg|*.PNG|*.JPG) command -v tesseract >/dev/null && tesseract "$f" - -l ara+eng 2>/dev/null >>"$CTX" || say "محتاج tesseract + ara";;
    *.txt|*.md) cat "$f" >>"$CTX";;
    *) say "نوع غير مدعوم"; return 1;;
  esac
  printf '\n\n' >>"$CTX"; say "تم تحميل: $f"; }
ask(){ q="$1"
  hits=$(awk -v q="$q" -f "$D/lib/search.awk" "$KB"/*.txt "$CTX" | sort -t"$(printf '\t')" -k1,1nr | head -n "${OM_TOP:-3}")
  [ -z "$hits" ] && { say "مش لاقي إجابة في المنهج. جرّب كلمات تانية أو /load ملف"; return 0; }
  ctx=$(printf '%s\n' "$hits" | cut -f2-)
  L="${OM_LLAMA:-llama-cli}"
  if [ -n "$OM_MODEL" ] && command -v "$L" >/dev/null; then
    "$L" -m "$OM_MODEL" -n 300 --no-display-prompt -p "أنت مدرس لطالب أولى إعدادي. اعتمد على النص فقط واشرح ببساطة.
النص:
$ctx
السؤال: $q
الإجابة:" 2>/dev/null
  else printf '%s\n' "$ctx" | sed 's/^/• /'; fi; }
usage(){ say "الاستخدام: offlinemind.sh [-f ملف.pdf] [-i صورة.png] [-q سؤال]"; say "متغيرات اختيارية: OM_MODEL=model.gguf OM_LLAMA=llama-cli"; }
while getopts f:i:q:h o; do case $o in f|i) load "$OPTARG";; q) ask "$OPTARG"; exit 0;; *) usage; exit 0;; esac; done
say "OfflineMind | اكتب سؤالك  /load ملف  /help  /quit"
while printf '> '; IFS= read -r l; do
  case "$l" in /quit|/q) break;; /help) usage;; /load\ *) load "${l#/load }";; "") ;; *) ask "$l";; esac
done
