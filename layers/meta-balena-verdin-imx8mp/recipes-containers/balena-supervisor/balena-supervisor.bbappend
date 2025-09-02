# Handle balena-supervisor when image download fails
# This is needed when building offline or when supervisor images are not accessible

inherit systemd

do_install() {
    bbwarn "Balena supervisor image not available, installing placeholder"
    
    install -d ${D}${datadir}/balena-supervisor
    echo "Balena supervisor v${PV} placeholder" > ${D}${datadir}/balena-supervisor/README
    echo "supervisor_tag=v${PV}" > ${D}${datadir}/balena-supervisor/supervisor.conf

    # Create empty supervisor directory structure
    install -d ${D}${localstatedir}/lib/balena-supervisor
    
    # Create minimal systemd service file to satisfy packaging requirements
    install -d ${D}${systemd_system_unitdir}
    cat > ${D}${systemd_system_unitdir}/balena-supervisor.service << EOF
[Unit]
Description=Balena Supervisor (Placeholder)
After=docker.service
Requires=docker.service

[Service]
Type=simple
ExecStart=/bin/true
RemainAfterExit=yes

[Install]
WantedBy=multi-user.target
EOF
}

# Remove systemd service management since we're providing a placeholder
SYSTEMD_SERVICE:${PN} = ""

FILES:${PN} = "${datadir}/balena-supervisor ${localstatedir}/lib/balena-supervisor ${systemd_system_unitdir}/balena-supervisor.service ${sysconfdir}/systemd/system/balena-supervisor.service.d"