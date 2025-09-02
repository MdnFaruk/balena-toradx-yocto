# meta-balena-verdin-imx8mp

BalenaOS layer for **Toradex Verdin iMX8M Plus** modules with **Dahlia carrier board**.

## Overview

This meta layer enables building BalenaOS for Toradex Verdin iMX8M Plus modules. It provides:

- Complete BalenaOS integration for Verdin iMX8MP
- U-Boot integration with BalenaOS bootloader
- Kernel configuration optimized for containers
- WiFi/Bluetooth support (ath10k driver)
- Graphics support via Vivante GPU
- eMMC and SD card boot support
- Dahlia carrier board support

## Supported Hardware

- **Module**: Toradex Verdin iMX8M Plus (all variants)
- **Carrier Board**: Dahlia Developer Board
- **Storage**: eMMC (primary), SD card (development)
- **Connectivity**: WiFi 802.11ac, Bluetooth 5.0, Gigabit Ethernet
- **Display**: HDMI, MIPI-DSI
- **Camera**: MIPI-CSI (4-lane)

## Quick Start

See [BUILD_INSTRUCTIONS.md](BUILD_INSTRUCTIONS.md) for complete build guide.

### Minimal setup:

1. Clone required layers (Yocto Kirkstone)
2. Copy sample configurations
3. Build: `bitbake balena-image`
4. Flash to SD card or eMMC

## Layer Structure

```
meta-balena-verdin-imx8mp/
├── conf/
│   ├── layer.conf                    # Layer configuration
│   ├── machine/
│   │   └── verdin-imx8mp.conf       # Machine definition
│   └── samples/                     # Sample configurations
├── recipes-bsp/
│   └── u-boot/                      # U-Boot integration
├── recipes-core/
│   └── images/                      # Image recipes
├── recipes-graphics/
│   └── cairo/                       # Graphics fixes
├── recipes-kernel/
│   └── linux/                       # Kernel configuration
├── recipes-support/
│   ├── balena-info/                 # Device info
│   ├── hostapp-update-hooks/        # Update scripts
│   └── resin-init/                  # Initialization
└── verdin-imx8mp.coffee            # Device type definition
```

## Key Features

### Container Support
- Docker runtime optimized for ARM64
- OverlayFS storage driver
- Container networking (bridge, host, overlay)
- Resource management (cgroups, namespaces)

### Boot Configuration
- U-Boot with BalenaOS integration
- Dual A/B root filesystem support
- Rollback protection
- Over-the-air updates

### Hardware Integration
- WiFi: ath10k driver (QCA6174A)
- Bluetooth: HCI UART interface
- GPU: Vivante GC7000 Lite support
- Camera: MIPI-CSI interface support
- Display: HDMI and MIPI-DSI outputs

### Development Features
- Serial console: ttymxc2 (115200 baud)
- SSH access via BalenaOS
- Local development mode
- Container debugging tools

## Configuration

### Machine Variables

```bash
MACHINE = \"verdin-imx8mp\"
DISTRO = \"balena-os\"
BALENA_STORAGE = \"overlay2\"
```

### Device Tree Selection

Available device trees:
- `freescale/imx8mp-verdin-nonwifi-dahlia.dtb` - WiFi disabled
- `freescale/imx8mp-verdin-wifi-dahlia.dtb` - WiFi enabled
- `freescale/imx8mp-verdin-nonwifi-dev.dtb` - Development board, WiFi disabled
- `freescale/imx8mp-verdin-wifi-dev.dtb` - Development board, WiFi enabled

### Boot Configuration

- **Primary boot**: eMMC boot0 partition
- **Fallback boot**: SD card
- **Boot command**: BalenaOS integrated
- **Environment**: Stored in eMMC

## Testing

### Verification Steps

1. **Boot test**: System boots to BalenaOS
2. **Network test**: WiFi/Ethernet connectivity
3. **Container test**: Docker containers run correctly
4. **Update test**: OTA updates work
5. **Hardware test**: GPIO, I2C, SPI interfaces

### Known Limitations

- OptEE support disabled (conflicts with containers)
- Some Toradex-specific tools not included
- GPU acceleration may require additional configuration

## Contributing

1. Fork the repository
2. Create feature branch
3. Make changes with proper commit messages
4. Test on actual hardware
5. Submit pull request

## Support

- **Hardware**: [Toradex Support](https://developer.toradex.com/support)
- **BalenaOS**: [Balena Documentation](https://www.balena.io/docs/)
- **Yocto**: [Yocto Project Documentation](https://docs.yoctoproject.org/)

## License

This layer is distributed under the same license terms as the base Yocto Project layers (MIT/GPLv2).

## Version History

- **v1.0.0**: Initial release
  - Basic BalenaOS integration
  - Dahlia carrier board support
  - WiFi/Bluetooth functionality
  - Container runtime optimization

---

**Note**: This layer is designed for production use with Toradex Verdin iMX8M Plus modules. For development and testing, consider using the development device trees and configurations.