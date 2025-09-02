# Fix cairo build for iMX8MP GPU - following meta-resin-toradex pattern
# Remove EGL and GLESv2 support that may cause conflicts with BalenaOS
PACKAGECONFIG:remove:mx8mp = " egl glesv2"
PACKAGECONFIG:remove:imx8mp = " egl glesv2"