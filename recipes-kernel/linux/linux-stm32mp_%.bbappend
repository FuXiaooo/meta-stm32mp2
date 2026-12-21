FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
#SRC_URI:append = " file://stm32mp257f-ev1.dts"
#SRC_URI:append = " file://stm32mp23xf.dtsi"
#SRC_URI:append = " file://stm32mp25-pinctrl.dtsi"
#SRC_URI:append = " file://stm32mp251.dtsi"
SRC_URI:append = " file://${SELF_DEF_MACHINE}/stm32mp257.config;subdir=arch/arm64/configs"

KERNEL_CONFIG_FRAGMENTS:append = " ${S}/arch/arm64/configs/stm32mp257.config"
DTS_SRC := "${THISDIR}/files/${SELF_DEF_MACHINE}"
DTS_DEST := "${S}/arch/arm64/boot/dts/st"
DEF_DEST := "${S}/arch/arm64/configs"

do_configure:prepend() {
#    cp -r "${DTS_SRC}"/*.config "${DEF_DEST}"/
  #  cp -r "${DTS_SRC}"/*.dts "${DTS_DEST}"/
 #   cp -r "${DTS_SRC}"/*.dtsi "${DTS_DEST}"/
}
