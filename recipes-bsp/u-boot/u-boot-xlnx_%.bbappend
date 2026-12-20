# Board-specific device tree for U-Boot.
#
# xilinx_zynq_virt_defconfig defaults to zynq-zc706, which makes U-Boot report
# "DRAM: 1 GiB" (the board has 256 MB) and place the FDT at 0x2FFFA000 — outside
# real RAM. That only works because the DDR controller aliases the address; it
# is luck, not correctness.
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append:ebaz4205 = " \
    file://zynq-ebaz4205.dts;subdir=git/arch/arm/dts \
    file://0001-add-ebaz4205-dts.patch \
    file://ebaz4205.cfg \
    "
