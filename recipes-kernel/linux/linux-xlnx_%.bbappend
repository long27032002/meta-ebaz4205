# Device tree additions for the EBAZ4205.
#
#   0001  keep FCLK0 running so PL peripherals have a clock
#   0002  describe the AXI GPIO at 0x41200000 and the two board LEDs
#   0003  expose the custom AXI peripheral at 0x41210000 through UIO
#
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI:append:ebaz4205 = " \
    file://0001-ebaz4205-keep-fclk0-enabled.patch \
    file://0002-ebaz4205-axi-gpio-leds.patch \
    file://0003-ebaz4205-axi-demo-uio.patch \
    "
