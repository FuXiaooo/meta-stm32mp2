FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI:append = " file://stm32mp25-ddr4-2x8Gbits-2x16bits-1200MHz.dtsi"
SRC_URI:append = " file://stm32mp251.dtsi"
SRC_URI:append = " file://stm32mp257f-ev1.dts"
SRC_URI:append = " file://stm32mp257f-ev1-ca35tdcid-fw-config.dtsi"



do_configure:append() {
    install -m 644 ${UNPACKDIR}/stm32mp25-ddr4-2x8Gbits-2x16bits-1200MHz.dtsi ${S}/fdts/
    install -m 644 ${UNPACKDIR}/stm32mp251.dtsi ${S}/fdts/
    install -m 644 ${UNPACKDIR}/stm32mp257f-ev1.dts ${S}/fdts/
    install -m 644 ${UNPACKDIR}/stm32mp257f-ev1-ca35tdcid-fw-config.dtsi ${S}/fdts/
}
