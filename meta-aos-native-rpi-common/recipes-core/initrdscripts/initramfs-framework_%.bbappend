FILESEXTRAPATHS:prepend := "${THISDIR}/initramfs-framework:"

SRC_URI += " \
    file://firstrunuser \
"

PACKAGES += " \
    initramfs-module-firstrunuser \
"

SUMMARY:initramfs-module-firstrunuser = "apply the user account configured by Raspberry Pi Imager"
RDEPENDS:initramfs-module-firstrunuser = "${PN}-base initramfs-module-kmsglog initramfs-module-rootfs"
FILES:initramfs-module-firstrunuser = "/init.d/92-firstrunuser"

do_install:append() {
    # firstrunuser: after rootfs (90) is mounted, before aosupdate (95) switches it to an update image
    install -m 0755 ${UNPACKDIR}/firstrunuser ${D}/init.d/92-firstrunuser
}
