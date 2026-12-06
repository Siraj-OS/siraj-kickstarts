# استيراد قالب Fedora KDE الرسمي كقاعدة
%include /usr/share/spin-kickstarts/fedora-live-kde.ks

# إعدادات اللغة والوقت الافتراضية (يمكن تغييرها أثناء التثبيت)
lang ar_EG.UTF-8
timezone Africa/Cairo --utc

# إضافة مستودع توزيعة سراج (COPR)
repo --name=siraj-os --baseurl=https://download.copr.fedorainfracloud.org/results/doctorit9/siraj-os/fedora-45-x86_64/

# إضافة مستودعات نواة CachyOS وإعداداتها (COPR)
repo --name=cachyos-kernel --baseurl=https://download.copr.fedorainfracloud.org/results/bieszczaders/kernel-cachyos/fedora-45-x86_64/
repo --name=cachyos-addons --baseurl=https://download.copr.fedorainfracloud.org/results/bieszczaders/kernel-cachyos-addons/fedora-45-x86_64/

%packages
# إزالة نواة فيدورا الافتراضية
-kernel
-kernel-core
-kernel-modules
-kernel-modules-core

# تثبيت نواة CachyOS وإعداداتها
kernel-cachyos
kernel-cachyos-devel-matched
cachyos-settings

# تثبيت حزم توزيعة سراج الخاصة 
siraj-release
siraj-kde-settings
%end

%post
# السماح بتحميل وحدات نواة CachyOS مع SELinux
setsebool -P domain_kernel_load_modules on
%end