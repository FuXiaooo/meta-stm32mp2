FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
#SRC_URI:append = " file://stm32mp257f-ev1.dts"
#SRC_URI:append = " file://stm32mp257f-ev1-ca35tdcid-rif.dtsi"

DTS_SRC := "${THISDIR}/files/${SELF_DEF_MACHINE}"
DTS_DEST := "${S}/core/arch/arm/dts"

do_configure:prepend() {

#    cp -r "${DTS_SRC}"/*.dts "${DTS_DEST}"/
#    cp -r "${DTS_SRC}"/*.dtsi "${DTS_DEST}"/
}
