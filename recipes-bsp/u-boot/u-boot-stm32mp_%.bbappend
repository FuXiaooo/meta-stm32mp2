FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
#SRC_URI:append = " file://stm32mp25_defconfig"
#SRC_URI:append = " file://stm32mp257f-ev1.dts"
# 强制清空外部设备树路径
EXT_DTS = ""
# 禁用外部设备树构建目标
UBOOT_BUILD_EXT_DT = "0"


DTS_SRC := "${THISDIR}/files/${SELF_DEF_MACHINE}"
DTS_DEST := "${S}/dts/upstream/src/arm64/st"
DEF_DEST := "${S}/configs"

do_configure:prepend() {
    cp -r "${DTS_SRC}"/stm32mp25_defconfig "${DEF_DEST}"/
    cp -r "${DTS_SRC}"/*.dts "${DTS_DEST}"/
#    cp -r "${DTS_SRC}"/*.dtsi "${DTS_DEST}"/
}

