
LICENSE = "MIT"

# 添加基础编译工具链（gcc, make, binutils 等）
IMAGE_INSTALL:append = " packagegroup-core-buildessential"

# 如果需要更多工具（如 g++、gdb）
IMAGE_INSTALL:append = " cmake"

# 确保 SDK 包含静态开发库
SDKIMAGE_FEATURES:append = " staticdev-pkgs"

# 或将 OpenCV 静态开发包加入 SDK 任务列表
TOOLCHAIN_TARGET_TASK:append = " opencv-staticdev"

