# Freefall 0.3.1 中文版（本地构建）

本分支提供 macOS 中文客户端、测试和组装脚本。基于 [官方 v0.3.1](https://github.com/walidboulanouar/freefall/tree/v0.3.1)，移植了 [lxs070901 的简体中文界面和语言切换](https://github.com/lxs070901/freefall-zh-cn/tree/v0.3.1)，两者均采用 MIT 许可证。新增了隐私说明、权限、语音模型和密码管理器等中文文案。官方 FreefallClient 和 FreefallCore 代码保持原样。

## 使用

默认在程序坞显示图标。可从「设置 → 通用 → 在程序坞中显示」立即开关，重启后仍保留选择。关闭后仍可从菜单栏进入设置。应用在前台时也可用 ⌘, 打开设置。

先退出其他版本的 Freefall，避免共享快捷键与本机服务端口。打开中文版后可从菜单栏进入「设置 → 通用 → 界面语言」切换简体中文和 English。语言选择不影响语音识别或模型。部分运行提示、模型输出和示例指令可能沿用英文。

应用标识和默认钥匙串服务名为 local.freefall.zh，偏好设置与系统授权独立。模型缓存、文件配置、历史记录等仍可能使用原来的用户目录。官方更新不会自动带上中文改动。

## 本机重建

需 Apple 芯片 Mac、Swift 6 工具链及已安装的官方 /Applications/Freefall.app 0.3.1。进入本目录执行 `bash build-zh.sh`，新应用会写入 build 目录，使用本地临时签名。组装时从官方版复制 Resources（含 Python 后端），不改动原 App。单元测试在 app 目录执行 `swift test --no-parallel`。
