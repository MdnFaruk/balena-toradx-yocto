deviceTypesCommon = require '@resin.io/device-types/common'
{ networkOptions, commonImg, instructions } = deviceTypesCommon

module.exports =
    version: 1
    slug: 'verdin-imx8mp'
    name: 'Toradex Verdin iMX8M Plus'
    arch: 'aarch64'
    state: 'new'

    stateInstructions:
        postProvisioning: [
            'Reboot the device to complete setup'
        ]

    instructions: [
        'Flash the downloaded image to an SD card'
        'Insert the SD card into the Verdin iMX8M Plus'
        'Power on the device'
    ].concat(postProvisioningInstructions)

    gettingStartedLink:
        windows: 'http://docs.balena.io/verdin-imx8mp/nodejs/getting-started/#adding-your-first-device'
        osx: 'http://docs.balena.io/verdin-imx8mp/getting-started/#adding-your-first-device'
        linux: 'http://docs.balena.io/verdin-imx8mp/getting-started/#adding-your-first-device'

    supportsBlink: true

    yocto:
        machine: 'verdin-imx8mp'
        image: 'balena-image'
        fstype: 'balenaos-img'
        version: 'yocto-kirkstone'
        deployArtifact: 'balena-image-verdin-imx8mp.balenaos-img'
        compressed: true

    options: []

    configuration:
        config:
            partition:
                primary: 1
            path: '/config.json'

    initialization: commonImg.initialization

postProvisioningInstructions = [
    'Remove the SD card and insert it into the Verdin iMX8M Plus'
    'Power cycle the device'
    'Your device should appear in the balenaCloud dashboard shortly'
]