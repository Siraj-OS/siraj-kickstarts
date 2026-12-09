# ملفات Kickstart لتوزيعة سراج (`siraj-kickstarts`)

المستودع ده مخصّص لقوالب **Kickstart** الخاصة ببناء نسخ فيدورا التقليدية (مثل `lorax` / `livemedia-creator`) لتوزيعة **سراج**.

> ملاحظة: البناء الأساسي حالياً انتقل إلى **KIWI-NG** في مستودع [`siraj-kiwi`](https://github.com/Siraj-OS/siraj-kiwi)، والملف الموجود هنا محفوظ كمرجع أو لو حبيت تبني ISO بأدوات Kickstart.

## محتويات المستودع

- `siraj-kde.ks`: قالب يعتمد على `fedora-live-kde.ks` مع:
  - ضبط اللغة على `ar_EG.UTF-8` والتوقيت على `Africa/Cairo`.
  - إضافة مستودعات COPR الخاصة بتوزيعة سراج (`doctorit9/siraj-os`) ونواة CachyOS.
  - استبدال نواة فيدورا الافتراضية بـ `kernel-cachyos` وإعداداته.
  - تفعيل صلاحية SELinux (`domain_kernel_load_modules`) علشان وحدات النواة تشتغل بدون مشاكل.

## الرخصة

مرخّص تحت رخصة [GPL-3.0-or-later](LICENSE).
