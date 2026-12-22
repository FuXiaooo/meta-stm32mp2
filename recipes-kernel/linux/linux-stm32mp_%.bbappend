FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

CONFIG_FILE = "${SELF_DEF_MACHINE}_defconfig"

KERNEL_CONFIG_FRAGMENTS:append = " ${S}/arch/arm64/configs/${CONFIG_FILE}"
DTS_SRC := "${THISDIR}/files/${SELF_DEF_MACHINE}"
DTS_DEST := "${S}/arch/arm64/boot/dts/st"
DEF_DEST := "${S}/arch/arm64/configs"

do_configure:prepend() {
    cp -r "${DTS_SRC}"/${CONFIG_FILE} "${DEF_DEST}"/
    cp -r "${DTS_SRC}"/*.dts "${DTS_DEST}"/
    cp -r "${DTS_SRC}"/*.dtsi "${DTS_DEST}"/
}
