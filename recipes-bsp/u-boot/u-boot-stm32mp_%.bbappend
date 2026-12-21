FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

DTS_SRC := "${THISDIR}/files/${SELF_DEF_MACHINE}"
DTS_DEST := "${S}/dts/upstream/src/arm64/st"
DEF_SRC := "${THISDIR}/files/${SELF_DEF_MACHINE}/stm32mp25_defconfig"
DEF_DEST := "${S}/configs"

do_configure:prepend() {
    cp -r "${DEF_SRC}" "${DEF_DEST}"/
    cp -r "${DTS_SRC}"/*.dts "${DTS_DEST}"/
#    cp -r "${DTS_SRC}"/*.dtsi "${DTS_DEST}"/
}

