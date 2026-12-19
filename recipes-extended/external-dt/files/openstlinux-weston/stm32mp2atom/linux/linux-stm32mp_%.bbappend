FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI:append = " file://stm32mp257f-ev1.dts"
SRC_URI:append = " file://stm32mp23xf.dtsi"
SRC_URI:append = " file://stm32mp25-pinctrl.dtsi"
SRC_URI:append = " file://stm32mp251.dtsi"
SRC_URI:append = " file://stm32mp257.config;subdir=fragments"

KERNEL_CONFIG_FRAGMENTS:append = " ${WORKDIR}/fragments/stm32mp257.config"

do_configure:append() {
    install -m 644 ${UNPACKDIR}/stm32mp257f-ev1.dts ${S}/arch/arm64/boot/dts/st/
    install -m 644 ${UNPACKDIR}/stm32mp23xf.dtsi ${S}/arch/arm64/boot/dts/st/
    install -m 644 ${UNPACKDIR}/stm32mp25-pinctrl.dtsi ${S}/arch/arm64/boot/dts/st/
    install -m 644 ${UNPACKDIR}/stm32mp251.dtsi ${S}/arch/arm64/boot/dts/st/
}
