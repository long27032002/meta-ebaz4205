# Custom boot script for the EBAZ4205: boot.cmd.generic.root plus bitstream
# loading, plus an NFS-root development mode. See the comments inside
# files/boot.cmd.ebaz4205 for why each piece is needed.
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI:append:ebaz4205 = " file://boot.cmd.ebaz4205"
