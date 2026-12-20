SUMMARY = "PL bitstream for the EBAZ4205 (ENET0 via EMIO)"
DESCRIPTION = "Exported from Vivado 2024.2. Routes ENET0 EMIO out to PL bank 34 \
so the IP101GA PHY can be driven in MII mode. U-Boot loads this BEFORE booting \
the kernel: the Ethernet signals pass through PL fabric, so with an \
unconfigured PL the pins carry nothing."

LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://ebaz4205.bit"

COMPATIBLE_MACHINE = "^ebaz4205$"
PACKAGE_ARCH = "${MACHINE_ARCH}"
INHIBIT_DEFAULT_DEPS = "1"

# Nothing to compile, just a file to copy
do_configure[noexec] = "1"
do_compile[noexec]   = "1"
do_install[noexec]   = "1"

inherit deploy

do_deploy() {
    # ${WORKDIR}, NOT ${UNPACKDIR}: UNPACKDIR only exists from Yocto 5.1
    # (walnascar) onwards. We are on scarthgap 5.0, where it expands to the
    # empty string, making the path "/ebaz4205.bit" and install report
    # "cannot stat".
    install -D -m 0644 ${WORKDIR}/ebaz4205.bit ${DEPLOYDIR}/ebaz4205.bit
}
addtask deploy before do_build after do_compile
