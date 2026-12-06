FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI:append = " file://stm32mp257f-ev1.dts"
SRC_URI:append = " file://stm32mp257f-ev1-ca35tdcid-rif.dtsi"


do_configure:append() {
    install -m 644 ${UNPACKDIR}/stm32mp257f-ev1.dts ${S}/core/arch/arm/dts/
    install -m 644 ${UNPACKDIR}/stm32mp257f-ev1-ca35tdcid-rif.dtsi ${S}/core/arch/arm/dts/
}
