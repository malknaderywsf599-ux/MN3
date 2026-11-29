# OfflineMind — مساعد مذاكرة أولى إعدادي (أوفلاين)
بدون API وبدون إنترنت. يعمل بـ sh + awk في أي ترمنال (Termux / Linux / macOS).

## تشغيل
    git clone <رابط-مشروعك> && cd OfflineMind
    sh offlinemind.sh                       # وضع المحادثة
    sh offlinemind.sh -q "ما هي الخلية"     # سؤال واحد
    sh offlinemind.sh -f كتاب.pdf -i صورة.png -q "اشرح الدرس"   # PDF + صورة معا

## اختياري
- pdftotext (poppler) لقراءة PDF، و tesseract + بيانات ara لقراءة الصور.
- نموذج GGUF محلي: `OM_MODEL=model.gguf sh offlinemind.sh` (يحتاج llama.cpp) للشرح بصياغة أفضل.

## إضافة منهج
ضع ملف .txt في kb/ (فقرات بينها سطر فاضي) — يُفهرس تلقائيا.
