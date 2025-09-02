FILESEXTRAPATHS:append := ":${THISDIR}/files"

HOSTAPP_HOOKS:append = " \
    99-flash-bootloader \
    99-balena-uboot \
"

# Add U-Boot tools dependency for fw_setenv/fw_printenv
RDEPENDS:${PN}:append = " u-boot-fw-utils"

# Note: fw_env.config is provided by libubootenv0 package, no need to install it separately