# vivo PD2196 的 TWRP 设备树

本设备树用于 vivo V2196A（设备代号 PD2196）的 TWRP recovery。

安装官方ota包前请确保您已恢复官方recovery。

## 设备与构建环境

- TWRP 产品：twrp_PD2196
- 已验证的源码清单：minimal-manifest-twrp/platform_manifest_twrp_aosp
- 分支：twrp-12.1
- Android 产品基线：Android 15(15.3.15.3.W10)
- recovery 分区大小：192 MiB

将本目录放到源码树的 device/vivo/PD2196，并同步 TWRP 12.1 所需的公共仓库。然后在源码树根目录运行：

    source build/envsetup.sh
    lunch twrp_PD2196-eng
    mka recoveryimage

生成的镜像位于：

    out/target/product/PD2196/recovery.img

## 设备适配内容

- 默认简体中文界面，并关闭默认振动。
- 使用设备实测的 CPU 温度和电池电量读取路径。
- 为设备的 FBE、metadata encryption、KeyMint/Keymaster 运行环境提供所需配置和 vendor 组件。
- 保留 recovery 内核模块、触摸固件、预置内核、DTB 与 DTBO。
- 分开维护 TWRP 使用的 recovery.fstab 和 Android fs_mgr 使用的 recovery/android.fstab。两份表服务于不同组件，不要互相替代。

此前在 PD2196 上验证过 recovery 启动、触摸、ADB、简体中文、FBE PIN 解密及返回系统等功能。更改内核、fstab、加密参数或 vendor 文件后，应重新进行对应的设备实测。

## 重要文件

- BoardConfig.mk：架构、recovery、AVB、加密及 TWRP 配置。
- device.mk、Android.mk：设备文件和 recovery vendor 组件的打包规则。
- recovery.fstab：TWRP 分区表。
- recovery/android.fstab：Android fs_mgr 分区表，包含 BCB 访问所需的 /misc 条目。
- recovery/root/：recovery init 配置、vendor 服务、库、固件及模块。
- prebuilt/：设备使用的内核、DTB 和 DTBO。设备树配置使用这些预置文件构建 recovery。

## 许可与预置文件

设备树源文件按各文件头部声明的许可证发布。prebuilt/ 和 recovery/root/vendor/ 中包含从设备固件提取或为该设备构建所需的二进制文件；这些文件的许可由各自权利人决定。公开分发前，请确认你有权重新分发它们。
