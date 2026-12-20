SUMMARY = "Wait on the interrupt from the custom AXI peripheral via UIO"
DESCRIPTION = "Configures the periodic interrupt in rtl/ebaz_axi_demo.v, then \
blocks on /dev/uio0 and reports the interval between interrupts. Demonstrates \
taking a PL interrupt all the way to userspace with no kernel module."

LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://irqtest"

COMPATIBLE_MACHINE = "^ebaz4205$"
RDEPENDS:${PN} = "python3-core python3-mmap"

S = "${WORKDIR}"
do_configure[noexec] = "1"
do_compile[noexec]   = "1"

do_install() {
    install -D -m 0755 ${WORKDIR}/irqtest ${D}${bindir}/irqtest
}
