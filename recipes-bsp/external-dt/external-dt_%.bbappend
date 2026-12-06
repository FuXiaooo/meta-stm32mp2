# external-dt_%.bbappend

# 确保BitBake能在你的文件目录中找到源文件
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# 将你的DTS文件添加到配方的源文件列表中
# linux
SRC_URI:append = " file://linux/stm32mp257f-ev1.dts;subdir=linux"
SRC_URI:append = " file://linux/stm32mp23xf.dtsi;subdir=linux"
SRC_URI:append = " file://linux/stm32mp25-pinctrl.dtsi;subdir=linux"
SRC_URI:append = " file://linux/stm32mp251.dtsi;subdir=linux"
# SRC_URI:append = " file://linux/stm32mp257.config"

# optee
SRC_URI:append = " file://optee/stm32mp257f-ev1.dts;subdir=optee"
SRC_URI:append = " file://optee/stm32mp257f-ev1-ca35tdcid-rif.dtsi;subdir=optee"

# tf-a
SRC_URI:append = " file://trusted-firmware-a/stm32mp25-ddr4-2x8Gbits-2x16bits-1200MHz.dtsi;subdir=trusted-firmware-a"
SRC_URI:append = " file://trusted-firmware-a/stm32mp251.dtsi;subdir=trusted-firmware-a"
SRC_URI:append = " file://trusted-firmware-a/stm32mp257f-ev1.dts;subdir=trusted-firmware-a"
SRC_URI:append = " file://trusted-firmware-a/stm32mp257f-ev1-ca35tdcid-fw-config.dtsi;subdir=trusted-firmware-a"

# uboot
SRC_URI:append = " file://u-boot/stm32mp257f-ev1.dts;subdir=u-boot"

# 在do_deploy任务后追加操作，将你的文件覆盖到最终部署目录
do_deploy:append() {
    # 根据STM32MP2的约定，Linux设备树通常部署在 ${DEPLOYDIR}/stm32mp2/a35-td/linux/
    # 请务必确认你的目标路径与ST官方结构一致
    install -d ${DEPLOYDIR}/stm32mp2/a35-td/linux/
    install -m 0644 ${UNPACKDIR}/stm32mp257f-ev1.dts ${DEPLOYDIR}/stm32mp2/a35-td/linux/
    install -m 0644 ${UNPACKDIR}/stm32mp23xf.dtsi ${DEPLOYDIR}/stm32mp2/a35-td/linux/
    install -m 0644 ${UNPACKDIR}/linux/stm32mp25-pinctrl.dtsi ${DEPLOYDIR}/stm32mp2/a35-td/linux/
    install -m 0644 ${UNPACKDIR}/stm32mp251.dts ${DEPLOYDIR}/stm32mp2/a35-td/linux/
    install -m 0644 ${UNPACKDIR}/stm32mp257f-ev1.dts ${DEPLOYDIR}/stm32mp2/a35-td/linux/
    
     # OP-TEE
    install -d ${DEPLOYDIR}/stm32mp2/a35-td/optee
    install -m 0644 ${UNPACKDIR}/dt-src/optee/stm32mp257f-ev1.dts ${DEPLOYDIR}/stm32mp2/a35-td/optee/
    install -m 0644 ${UNPACKDIR}/dt-src/optee/stm32mp257f-ev1-ca35tdcid-rif.dts ${DEPLOYDIR}/stm32mp2/a35-td/optee/

    # TF-A
    install -d ${DEPLOYDIR}/stm32mp2/a35-td/tf-a
    install -m 0644 ${UNPACKDIR}/dt-src/tf-a/stm32mp25-ddr4-2x8Gbits-2x16bits-1200MHz.dtsi ${DEPLOYDIR}/stm32mp2/a35-td/tf-a/
    install -m 0644 ${UNPACKDIR}/dt-src/tf-a/stm32mp251.dtsi ${DEPLOYDIR}/stm32mp2/a35-td/tf-a/
    install -m 0644 ${UNPACKDIR}/dt-src/tf-a/stm32mp257f-ev1.dts ${DEPLOYDIR}/stm32mp2/a35-td/tf-a/
    install -m 0644 ${UNPACKDIR}/dt-src/tf-a/stm32mp257f-ev1-ca35tdcid-fw-config.dtsi ${DEPLOYDIR}/stm32mp2/a35-td/tf-a/

    # U-Boot
    install -d ${DEPLOYDIR}/stm32mp2/a35-td/u-boot
    install -m 0644 ${UNPACKDIR}/dt-src/u-boot/stm32mp257f-ev1.dts ${DEPLOYDIR}/stm32mp2/a35-td/u-boot/
}
