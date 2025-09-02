# Fix missing /etc/init.d directory for postinstall script

do_install:append () {
    # Create /etc/init.d directory for systemd-compat-units postinstall compatibility
    install -d ${D}${sysconfdir}/init.d
}