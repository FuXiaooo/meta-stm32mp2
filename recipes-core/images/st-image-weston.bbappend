LICENSE = "MIT"

# 添加基础编译工具链（gcc, make, binutils 等）
IMAGE_INSTALL:append = " packagegroup-core-buildessential"

# 如果需要更多工具（如 g++、gdb）
IMAGE_INSTALL:append = " cmake"

# 将 OpenCV 的静态开发包加入 SDK 目标 sysroot
IMAGE_INSTALL:append = " opencv-staticdev"


# 添加 OpenCV 核心运行时和开发文件
IMAGE_INSTALL:append = " libopencv-core libopencv-imgproc libopencv-highgui libopencv-videoio opencv-dev libstdc++"


ST_USERFS = "0"

# 追加 ISP 演示应用和 IQTune 目标端应用
IMAGE_INSTALL:append = " stm32-isp-iqtune-application-python"
IMAGE_INSTALL:remove = " userfs-cleanup-package"
