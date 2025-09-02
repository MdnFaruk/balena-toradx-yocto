# Common BalenaOS image configuration for Verdin iMX8MP
# Based on meta-resin-toradex pattern

IMAGE_FSTYPES:append = " balenaos-img"

# Boot partition files - using actual deployed imx-boot file name
BALENA_BOOT_PARTITION_FILES += " \
    imx-boot-${MACHINE}-sd.bin-flash_evk_emmc_fastboot:/imx-boot-${MACHINE}-sd.bin-flash_evk \
    ${KERNEL_IMAGETYPE}-initramfs-${MACHINE}.bin:/${KERNEL_IMAGETYPE} \
"

# Remove default extra_uEnv.txt that doesn't exist for this platform
BALENA_BOOT_PARTITION_FILES:remove = " extra_uEnv.txt:/extra_uEnv.txt "

# Image command for Verdin iMX8MP - following meta-resin-toradex pattern
IMAGE_CMD:balenaos-img:append:verdin-imx8mp () {
    # Flash U-Boot to the beginning of the image (like Apalis/Colibri pattern)
    dd if=${DEPLOY_DIR_IMAGE}/imx-boot-${MACHINE}-sd.bin-flash_evk_emmc_fastboot of=${BALENA_RAW_IMG} conv=notrunc seek=32 bs=1024  
}

# Image install packages
IMAGE_INSTALL:append = " \
    imx-boot \
    wireless-regdb-static \
    u-boot-fw-utils \
    kernel-modules \
    packagegroup-balena-connectivity \
"

# Remove packages that might conflict
IMAGE_INSTALL:remove = "kernel-image"
IMAGE_INSTALL:remove = "packagegroup-fsl-optee-imx"

# Core image extra packages to remove (conflicts with BalenaOS)
CORE_IMAGE_EXTRA_INSTALL:remove = " gpsd gps-utils connman wvdial ppp modemmanager "

# Image rootfs size
IMAGE_ROOTFS_SIZE = "487424"

# Boot partition size - set machine-specific following meta-resin-toradex pattern
# Need extra space for atomic copy operations (double the largest file size)
# Per BalenaOS specification, use significantly larger value for complex builds
RESIN_BOOT_SIZE:verdin-imx8mp = "262144"

# Dependencies
do_rootfs[depends] += " virtual/bootloader:do_deploy"
do_image_balenaos_img[depends] += " virtual/bootloader:do_deploy"