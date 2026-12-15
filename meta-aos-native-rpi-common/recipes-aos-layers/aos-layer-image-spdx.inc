# Aos layer images don't create an image: layer-generator disables do_image and
# do_image_complete, so there is no image output manifest. Disable the SPDX 3.0
# image tasks that need it. The rootfs SPDX document is still created.
do_create_image_spdx[noexec] = "1"
do_create_image_sbom_spdx[noexec] = "1"
