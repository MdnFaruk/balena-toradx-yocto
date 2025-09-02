# Balena OS for Toradex Verdin iMX8MP - Complete Build Guide

This guide provides step-by-step instructions to build Balena OS for the Toradex Verdin iMX8MP module with Dahlia carrier board.

**Note**: This layer follows the proven patterns from `meta-resin-toradex` for older Toradex modules, adapted for the modern Verdin iMX8MP platform.

## Prerequisites

- Ubuntu 20.04 or 22.04 LTS (or similar Linux distribution)
- At least 50GB free disk space
- Git installed
- Docker installed (optional, for containerized builds)

## Layer Setup

### 1. Create workspace and clone required layers:

```bash
mkdir verdin-imx8mp-balena && cd verdin-imx8mp-balena

# Core Yocto layers
git clone https://github.com/yoctoproject/poky -b kirkstone layers/poky
git clone https://github.com/openembedded/meta-openembedded -b kirkstone layers/meta-openembedded

# Freescale layers
git clone https://github.com/Freescale/meta-freescale -b kirkstone layers/meta-freescale

# Toradex layers
git clone https://git.toradex.com/cgit/meta-toradex-nxp.git -b kirkstone-5.15.y layers/meta-toradex-nxp

# Balena layers
git clone https://github.com/balena-os/meta-balena -b v6.6.2 layers/meta-balena

# CycloneDX layer for SBOM generation
git clone https://github.com/WindRiver-Labs/meta-cyclonedx -b kirkstone layers/meta-cyclonedx

# Copy your meta-balena-verdin-imx8mp layer to layers/
cp -r /path/to/meta-balena-verdin-imx8mp layers/
```

### 2. Initialize build environment:

```bash
source layers/poky/oe-init-build-env
```

### 3. Configure build:

Copy the sample configurations:

```bash
# Copy bblayers configuration
cp ../layers/meta-balena-verdin-imx8mp/conf/samples/bblayers.conf.sample conf/bblayers.conf

# Copy local configuration  
cp ../layers/meta-balena-verdin-imx8mp/conf/samples/local.conf.sample conf/local.conf
```

### 4. Verify layer configuration:

Your `conf/bblayers.conf` should contain:

```
BBLAYERS ?= \" \\n    ${TOPDIR}/../layers/meta-balena/meta-balena-rust \\n    ${TOPDIR}/../layers/meta-balena/meta-balena-common \\n    ${TOPDIR}/../layers/meta-balena/meta-balena-kirkstone \\n    ${TOPDIR}/../layers/meta-balena-verdin-imx8mp \\n    ${TOPDIR}/../layers/poky/meta \\n    ${TOPDIR}/../layers/poky/meta-poky \\n    ${TOPDIR}/../layers/meta-openembedded/meta-oe \\n    ${TOPDIR}/../layers/meta-openembedded/meta-python \\n    ${TOPDIR}/../layers/meta-openembedded/meta-perl \\n    ${TOPDIR}/../layers/meta-openembedded/meta-networking \\n    ${TOPDIR}/../layers/meta-openembedded/meta-filesystems \\n    ${TOPDIR}/../layers/meta-freescale \\n    ${TOPDIR}/../layers/meta-toradex-nxp \\n    ${TOPDIR}/../layers/meta-cyclonedx \\n    \"
```

Your `conf/local.conf` should have:

```
MACHINE = \"verdin-imx8mp\"
DISTRO = \"balena-os\"
```

## Build Process

### 1. Build the Balena OS image:

```bash
# Build the main BalenaOS image
bitbake balena-image

# Optionally, build the flasher image
bitbake balena-image-flasher
```

### 2. Build artifacts location:

After successful build, find the images in:
```
tmp/deploy/images/verdin-imx8mp/
```

Main artifacts:
- `balena-image-verdin-imx8mp.balenaos-img` - Main BalenaOS image
- `balena-image-flasher-verdin-imx8mp.balenaos-img` - Flasher image (if built)
- `imx-boot-verdin-imx8mp` - Bootloader binary

## Flashing Instructions

### Method 1: SD Card Boot

1. Flash the image to SD card:
   ```bash
   sudo dd if=balena-image-verdin-imx8mp.balenaos-img of=/dev/sdX bs=1M status=progress
   sudo sync
   ```

2. Insert SD card into Dahlia carrier board
3. Set boot switches for SD card boot
4. Power on the system

### Method 2: eMMC Flashing (via flasher image)

1. Flash flasher image to SD card:
   ```bash
   sudo dd if=balena-image-flasher-verdin-imx8mp.balenaos-img of=/dev/sdX bs=1M status=progress
   sudo sync
   ```

2. Insert SD card and boot - it will automatically flash eMMC
3. Remove SD card and set boot switches for eMMC boot
4. Power cycle the system

## Troubleshooting

### Common Build Issues:

1. **Missing dependencies**: Ensure all layers are cloned with correct branches
2. **Disk space**: Ensure sufficient disk space (>50GB)
3. **Network issues**: Check proxy settings if behind corporate firewall

### Runtime Issues:

1. **Boot failures**: Check serial console output on ttymxc2 (115200 baud)
2. **Network issues**: Verify WiFi/Ethernet drivers are loaded
3. **Container issues**: Check Docker daemon status

## Customization

### Adding custom applications:

1. Create application recipes in your layer
2. Add to IMAGE_INSTALL in local.conf:
   ```
   IMAGE_INSTALL:append = \" your-custom-app\"
   ```

### Hardware-specific configurations:

1. Device tree modifications: Add .dts files to kernel recipe
2. U-Boot environment: Modify u-boot patches
3. Kernel configuration: Add to BALENA_CONFIGS in kernel bbappend

## Support

- Balena OS Documentation: https://www.balena.io/docs/
- Toradex Documentation: https://developer.toradex.com/
- Yocto Project Documentation: https://docs.yoctoproject.org/

## Notes

- This layer is based on Yocto Kirkstone release
- Compatible with Balena OS v2024.01.0
- Tested with Toradex Verdin iMX8MP Quad 4GB + Dahlia carrier board
- Serial console available on ttymxc2 (115200 8N1)
- Default networking via WiFi (ath10k) and Ethernet
