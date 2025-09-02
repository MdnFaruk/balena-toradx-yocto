# Remove recovery module to keep initramfs size under 32MB
PACKAGE_INSTALL:remove = " initramfs-module-recovery"
PACKAGE_EXCLUDE = "kernel-image cryptodev-module"