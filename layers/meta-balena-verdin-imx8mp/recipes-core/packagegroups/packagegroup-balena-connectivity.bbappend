# Remove firmware that's not available for this platform or causes version conflicts
# The firmware warnings occur because BalenaOS expects older versions (20230404)
# but the current repositories have newer versions (1:20250311)
CONNECTIVITY_FIRMWARES:remove = " \
    linux-firmware-bcm43143 \
    linux-firmware-ath10k \
    linux-firmware-iwlwifi \
    linux-firmware-iwlwifi-7265d \
    linux-firmware-iwlwifi-8265 \
    linux-firmware-iwlwifi-7260 \
    linux-firmware-iwlwifi-6000-4 \
    linux-firmware-mt7601u \
    linux-firmware-wl18xx \
    linux-firmware-rtl8192cu \
    linux-firmware-iwlwifi-135-6 \
    linux-firmware-iwlwifi-6000g2b-6 \
    linux-firmware-ralink \
    linux-firmware-iwlwifi-6050-5 \
    linux-firmware-iwlwifi-7265 \
    linux-firmware-wl12xx \
    linux-firmware-rtl8188eu \
    linux-firmware-iwlwifi-8000c \
    linux-firmware-rtl8192su \
    linux-firmware-rtl8723b-bt \
    linux-firmware-iwlwifi-9260 \
    linux-firmware-iwlwifi-6000g2a-6 \
    linux-firmware-rtl8723 \
    linux-firmware-ath9k \
    linux-firmware-iwlwifi-3160 \
"