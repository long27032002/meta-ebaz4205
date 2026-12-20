SUMMARY = "Update SD boot-partition files over the network, from the board"
DESCRIPTION = "Fetches files by TFTP and writes them to the card's FAT \
partition from the running system, so the card never has to leave the board. \
Mainly for the PL bitstream, which cannot be loaded over the network at boot \
because Ethernet runs through EMIO and needs the PL already configured."

LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://update-boot"

COMPATIBLE_MACHINE = "^ebaz4205$"

# busybox provides tftp and mount; util-linux-mount is not required.
RDEPENDS:${PN} = "busybox"

S = "${WORKDIR}"
do_configure[noexec] = "1"
do_compile[noexec]   = "1"

do_install() {
    install -D -m 0755 ${WORKDIR}/update-boot ${D}${bindir}/update-boot
}
