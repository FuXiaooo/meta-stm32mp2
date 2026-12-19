FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
#SRC_URI:append = " file://stm32mp25-ddr4-2x8Gbits-2x16bits-1200MHz.dtsi"
#SRC_URI:append = " file://stm32mp251.dtsi"
#SRC_URI:append = " file://stm32mp257f-ev1.dts"
#SRC_URI:append = " file://stm32mp257f-ev1-ca35tdcid-fw-config.dtsi"

TFA_EXTERNAL_DT = ""
TFA_USE_EXTERNAL_DT = "0"

DTS_SRC := "${THISDIR}/files/${SELF_DEF_MACHINE}"
DTS_DEST := "${S}/fdts"

do_configure:prepend() {
    
    cp -r "${DTS_SRC}"/*.dts "${DTS_DEST}"/
    cp -r "${DTS_SRC}"/*.dtsi "${DTS_DEST}"/
}
