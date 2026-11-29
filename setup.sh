#!/bin/sh
# بعد تحميل الملفات منفصلة في نفس المجلد: شغّل  sh setup.sh  لترتيبها
for f in *__*; do [ -f "$f" ] || continue
  p=$(printf '%s' "$f" | sed 's#__#/#g; s#^github/#.github/#'); mkdir -p "$(dirname "$p")"; mv "$f" "$p"; done
chmod +x offlinemind.sh tests/test.sh 2>/dev/null
echo "تم. جرّب: sh offlinemind.sh -q 'ما هي الخلية'"
