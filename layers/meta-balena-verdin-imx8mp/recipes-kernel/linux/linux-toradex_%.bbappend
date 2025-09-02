FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

# Additional patches for BalenaOS integration (commented out until needed)
# SRC_URI:append = " \
#     file://0001-verdin-imx8mp-balenaos-integration.patch \
# "

# Inherit BalenaOS kernel integration
inherit kernel-balena

# Core BalenaOS kernel configurations
BALENA_CONFIGS:append = " balena "
BALENA_CONFIGS[balena] = " \
    CONFIG_CGROUPS=y \
    CONFIG_CGROUP_DEVICE=y \
    CONFIG_CGROUP_FREEZER=y \
    CONFIG_CGROUP_SCHED=y \
    CONFIG_CPUSETS=y \
    CONFIG_MEMCG=y \
    CONFIG_MEMCG_SWAP_ENABLED=y \
    CONFIG_KEYS=y \
    CONFIG_VETH=y \
    CONFIG_BRIDGE=y \
    CONFIG_BRIDGE_NETFILTER=y \
    CONFIG_IP_NF_FILTER=y \
    CONFIG_IP_NF_TARGET_MASQUERADE=m \
    CONFIG_NETFILTER_XT_MATCH_ADDRTYPE=y \
    CONFIG_NETFILTER_XT_MATCH_CONNTRACK=y \
    CONFIG_NETFILTER_XT_MATCH_IPVS=y \
    CONFIG_NETFILTER_XT_TARGET_REDIRECT=m \
    CONFIG_IP_NF_NAT=y \
    CONFIG_NF_NAT=y \
    CONFIG_POSIX_MQUEUE=y \
    CONFIG_USER_NS=y \
    CONFIG_SECCOMP=y \
    CONFIG_CGROUP_PIDS=y \
    CONFIG_BLK_CGROUP=y \
    CONFIG_BLK_DEV_THROTTLING=y \
    CONFIG_CGROUP_PERF=y \
    CONFIG_CGROUP_HUGETLB=y \
    CONFIG_NET_CLS_CGROUP=y \
    CONFIG_CGROUP_NET_PRIO=y \
    CONFIG_CFS_BANDWIDTH=y \
    CONFIG_FAIR_GROUP_SCHED=y \
    CONFIG_RT_GROUP_SCHED=y \
    CONFIG_IP_VS=y \
    CONFIG_IP_VS_NFCT=y \
    CONFIG_IP_VS_RR=y \
    CONFIG_EXT4_FS=y \
    CONFIG_EXT4_FS_POSIX_ACL=y \
    CONFIG_EXT4_FS_SECURITY=y \
    CONFIG_DEBUG_INFO_NONE=y \
    CONFIG_TASK_IO_ACCOUNTING=y \
    CONFIG_MODULE_COMPRESS=y \
    CONFIG_NFSD_V3=y \
"

# Additional configurations for Verdin iMX8MP specific needs
BALENA_CONFIGS:append = " balena_verdin_imx8mp "
BALENA_CONFIGS[balena_verdin_imx8mp] = " \
    CONFIG_IOSCHED_CFQ=y \
    CONFIG_CFQ_GROUP_IOSCHED=y \
"

# Enable additional filesystem support
BALENA_CONFIGS:append = " filesystems "
BALENA_CONFIGS[filesystems] = " \
    CONFIG_AUFS_FS=m \
    CONFIG_OVERLAY_FS=y \
    CONFIG_SQUASHFS=y \
    CONFIG_SQUASHFS_XATTR=y \
    CONFIG_SQUASHFS_ZLIB=y \
"

# WiFi and Bluetooth support for Verdin iMX8MP
BALENA_CONFIGS:append = " wifi_bt "
BALENA_CONFIGS[wifi_bt] = " \
    CONFIG_CFG80211=m \
    CONFIG_MAC80211=m \
    CONFIG_ATH10K=m \
    CONFIG_ATH10K_PCI=m \
    CONFIG_BT=m \
    CONFIG_BT_HCIUART=m \
    CONFIG_BT_HCIUART_H4=y \
    CONFIG_BRCMFMAC=m \
"

# Ralink WiFi support
BALENA_CONFIGS:append = " ralink "
BALENA_CONFIGS[ralink] = " \
    CONFIG_RT2800USB_RT55XX=y \
    CONFIG_RT2800USB_RT53XX=y \
"

# Additional networking for redsocks
BALENA_CONFIGS:append = " redsocks "
BALENA_CONFIGS[redsocks] = " \
    CONFIG_NETFILTER_XT_TARGET_REDIRECT=m \
"

# Task accounting
BALENA_CONFIGS:append = " task-accounting "
BALENA_CONFIGS[task-accounting] = " \
    CONFIG_TASK_IO_ACCOUNTING=y \
"

# Module compression
BALENA_CONFIGS:append = " module_compress "
BALENA_CONFIGS[module_compress] = " \
    CONFIG_MODULE_COMPRESS=y \
"

# NFS v3 support
BALENA_CONFIGS:append = " nfsd_v3 "
BALENA_CONFIGS[nfsd_v3] = " \
    CONFIG_NFSD_V3=y \
"

# Debug info settings
BALENA_CONFIGS:append = " no-debug-info "
BALENA_CONFIGS[no-debug-info] = " \
    CONFIG_DEBUG_INFO_NONE=y \
"

# GPU and display support
BALENA_CONFIGS:append = " gpu_display "
BALENA_CONFIGS[gpu_display] = " \
    CONFIG_DRM=y \
    CONFIG_DRM_IMX=y \
    CONFIG_DRM_IMX_HDMI=y \
    CONFIG_DRM_IMX_LDB=y \
    CONFIG_FB_IMX64=y \
"

# Fixes module loading
SCMVERSION = "n"

# Kernel package name
KERNEL_PACKAGE_NAME = "kernel"