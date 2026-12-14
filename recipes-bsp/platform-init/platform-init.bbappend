# Bat platform-init.bb cho machine ebaz4205.
#
# platform-init.bb trong meta-xilinx-core de COMPATIBLE_MACHINE = "$^"
# (regex khop KHONG machine nao) — no la mot cai khung trong, co y de nguoi
# dung tu bat cho board cua minh. SRC_URI cua no duoc sinh tu PLATFORM_INIT_FILES:
#     SRC_URI = file://ps7_init_gpl.c file://ps7_init_gpl.h
# nen chi can dat hai file do vao FILESEXTRAPATHS la xong.
#
# Hai file nay lay tu ebaz4205.xsa (Vivado GD3). Chung mang:
#   ARM PLL FDIV 40  -> 33.333 MHz x 40 / 2 = CPU 666.67 MHz
#   DDRC 0xF8006000 bit[3:2]=1 -> DDR bus 16-bit
# Sai mot trong hai thi DDR khong train va board im hoan toan.
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

COMPATIBLE_MACHINE:ebaz4205 = "ebaz4205"

# --- Va mot bug trong meta-xilinx rel-v2024.2 --------------------------------
# platform-init.bb khai:
#   LIC_FILES_CHKSUM = "file://${COREBASE}/meta/files/common-licenses/GPL-2.0;md5=801f..."
# Nhung scarthgap da doi ten file license sang dinh danh SPDX:
#   GPL-2.0  ->  GPL-2.0-only     (noi dung khong doi, md5 van la 801f...)
# nen do_populate_lic that bai voi "LIC_FILES_CHKSUM points to an invalid file".
#
# Bug nay ton tai duoc vi platform-init.bb de COMPATIBLE_MACHINE = "$^" — khop
# KHONG machine nao — nen khong bao gio duoc build tru khi co nguoi tu bat no.
#
# Chi doi TEN file, giu nguyen md5 801f... — vi GPL-2.0-only chinh la file
# GPL-2.0 cu duoc doi ten, noi dung khong he thay doi. Day la sua doi toi
# thieu, trung khop voi patch da gui len upstream, nen khi upstream nhan patch
# thi dong nay thanh thua va xoa duoc sach se.
# Dung ${COMMON_LICENSE_DIR} thay vi ${COREBASE}/meta/files/common-licenses:
# cung mot thu muc nhung la bien chinh thuc, khong phu thuoc bo cuc poky.
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/GPL-2.0-only;md5=801f80980d171dd6425610833a22dbe6"
