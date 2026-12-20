# Supply ps7_init_gpl.c/h exported from the Vivado design, and enable a recipe
# that meta-xilinx otherwise leaves dormant.
#
# platform-init.bb upstream sets COMPATIBLE_MACHINE = "$^", a regex that matches
# no machine at all, so the recipe is skipped unless a BSP layer opts in for its
# own machine. This is also why the license bug below has gone unnoticed
# upstream.
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

COMPATIBLE_MACHINE:ebaz4205 = "ebaz4205"

SRC_URI:append:ebaz4205 = " \
    file://ps7_init_gpl.c \
    file://ps7_init_gpl.h \
    "

# Upstream bug: LIC_FILES_CHKSUM still points at common-licenses/GPL-2.0, which
# no longer exists. Yocto renamed the common license files to their SPDX
# identifiers, so it is now GPL-2.0-only. The contents are unchanged, so the md5
# stays the same.
#
#   ERROR: platform-init-1.0-r0 do_populate_lic: QA Issue: platform-init:
#   LIC_FILES_CHKSUM points to an invalid file:
#   .../meta/files/common-licenses/GPL-2.0 [license-checksum]
#
# A patch has been submitted to the meta-xilinx mailing list. Drop this override
# once it lands.
LIC_FILES_CHKSUM = "file://${COREBASE}/meta/files/common-licenses/GPL-2.0-only;md5=801f80980d171dd6425610833a22dbe6"
