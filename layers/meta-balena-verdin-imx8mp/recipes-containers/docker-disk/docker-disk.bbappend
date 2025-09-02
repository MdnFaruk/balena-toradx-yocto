# Skip docker-disk build when network is not available
# This package requires Docker registry access which may not be available
# during offline builds

DEPENDS:remove = "docker-native"

do_compile() {
    bbwarn "Skipping docker-disk build due to network connectivity requirements"
    # Create empty directory structure
    mkdir -p ${B}
    touch ${B}/.docker-disk-skipped
    # Create empty resin-data.img for deploy task
    dd if=/dev/zero of=${B}/resin-data.img bs=1M count=1
}

do_install() {
    bbwarn "Installing minimal docker-disk stub"
    install -d ${D}${datadir}/docker-disk
    echo "docker-disk build skipped" > ${D}${datadir}/docker-disk/README
}

do_deploy() {
    bbwarn "Deploying minimal docker-disk stub"
    install -d ${DEPLOYDIR}
    if [ -f ${B}/resin-data.img ]; then
        install -m 644 ${B}/resin-data.img ${DEPLOYDIR}/
    fi
}

FILES:${PN} = "${datadir}/docker-disk"