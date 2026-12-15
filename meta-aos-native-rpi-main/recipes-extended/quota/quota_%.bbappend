# Aos quota disks are created with the ext4 "quota" feature (tune2fs -O quota) and
# mounted with usrquota,grpquota, so the kernel enables accounting and limits at
# mount time. systemd-fstab-generator still hooks up quotaon@<mount>.service for
# them, and quotaon then fails with EEXIST. Mask these instances.
AOS_QUOTA_MOUNTS = "var-aos-storages var-aos-states"

FILES:${PN} += "${sysconfdir}/systemd/system/quotaon@*.service"

do_install:append() {
    install -d ${D}${sysconfdir}/systemd/system

    for mount in ${AOS_QUOTA_MOUNTS}; do
        ln -sf /dev/null ${D}${sysconfdir}/systemd/system/quotaon@${mount}.service
    done
}
