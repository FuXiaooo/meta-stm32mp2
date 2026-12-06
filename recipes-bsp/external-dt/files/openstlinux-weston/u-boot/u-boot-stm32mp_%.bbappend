FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI:append = " file://stm32mp25_defconfig"
SRC_URI:append = " file://stm32mp257f-ev1.dts"

do_configure:append() {
    install -m 644 ${UNPACKDIR}/stm32mp257f-ev1.dts ${S}/arch/arm/dts/
    install -m 644 ${UNPACKDIR}/stm32mp25_defconfig ${S}/configs/
}

