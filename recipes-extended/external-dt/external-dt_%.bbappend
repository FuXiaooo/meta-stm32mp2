# external-dt_%.bbappend

# 确保BitBake能在你的文件目录中找到源文件
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# 把 stm32mp2atom 整套板目录传入，放到 external-dt 源码 stm32mp2/a35-td/
# SRC_URI:append = " file://stm32mp2atom;subdir=external-dt/stm32mp2/a35-td/"

# 根据 MACHINE 选择目录
DT_BASE_DIR := "${MACHINE}"
EXT_DTS = ""

DT_SRC := "${THISDIR}/files/${DISTRO}/${SELF_DEF_MACHINE}"
# 统一拷贝自定义整套设备树进 external-dt 工作目录
do_compile:prepend() {
    MY_DT_SRC="${DT_SRC}"
    BOARD_NAME="${MACHINE}"
    DEST="${S}/stm32mp2/a35-td"
    echo "${MY_DT_SRC}"
    mkdir -p "${DEST}"
    rm -r "${DEST}/linux"
    rm -r "${DEST}/optee"
    rm -r "${DEST}/tf-a"
    rm -r "${DEST}/u-boot"
    cp -r "${DT_SRC}/"* "${DEST}/"
#    cp -r "${MY_DT_SRC}/linux" "${DEST}/"
#    cp -r "${MY_DT_SRC}/optee" "${DEST}/"
#    cp -r "${MY_DT_SRC}/tf-a" "${DEST}/"
#    cp -r "${MY_DT_SRC}/u-boot" "${DEST}/"
}

