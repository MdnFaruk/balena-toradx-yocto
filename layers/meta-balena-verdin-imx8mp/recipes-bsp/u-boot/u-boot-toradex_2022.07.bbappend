# Fix COMPATIBLE_MACHINE for Verdin iMX8MP
COMPATIBLE_MACHINE = "(mx8-generic-bsp|verdin-imx8mp)"

# Inherit BalenaOS U-Boot integration
inherit resin-u-boot

# U-Boot configuration for BalenaOS
UBOOT_KCONFIG_SUPPORT = "1"

# BalenaOS specific U-Boot configurations
BALENA_UBOOT_DEVICE_TYPES = "mmc usb"
BALENA_DEVICE_FDT_ADDR_VAR ?= "fdt_addr_r"