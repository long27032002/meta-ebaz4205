SUMMARY = "Read and write physical memory addresses from userspace"
DESCRIPTION = "Small helper for poking PL registers over AXI without writing \
a kernel driver. Opens /dev/mem with O_SYNC so writes are not swallowed by \
the cache, and mmaps the containing page."

LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://plreg"

COMPATIBLE_MACHINE = "^ebaz4205$"

# Needs the Python interpreter and the mmap module at runtime.
RDEPENDS:${PN} = "python3-core python3-mmap"

S = "${WORKDIR}"

do_configure[noexec] = "1"
do_compile[noexec]   = "1"

do_install() {
    install -D -m 0755 ${WORKDIR}/plreg ${D}${bindir}/plreg
}
