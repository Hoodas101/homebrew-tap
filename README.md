# Hoodas101 Homebrew Tap

Official Homebrew tap for macOS apps maintained by [Hoodas101](https://github.com/Hoodas101).

## Available Casks

### [LidKeep](https://github.com/Hoodas101/lidkeep)

Turn off your Mac's display without putting the machine to sleep — remote desktop stays connected, and closed-lid tasks keep running.  
（关掉 Mac 屏幕但保持机器运行，远程桌面不断线、合盖不休眠。）

```bash
# Install / 安装
brew install --cask hoodas101/tap/lidkeep

# Upgrade / 升级
brew upgrade --cask lidkeep

# Uninstall / 卸载
brew uninstall --cask lidkeep
```

### First-Launch Note / 首次打开提示

LidKeep releases are currently ad-hoc signed (not notarized by Apple). Because Homebrew adds macOS's quarantine flag on install, Gatekeeper will block the first launch unless you clear it once:

由于目前未购买 Apple 开发者公证证书，首次通过 Homebrew 安装后需执行一次解除隔离命令：

```bash
xattr -dr com.apple.quarantine "/Applications/LidKeep.app"
```

---

## Support / 支持项目

A Star or bug report on [Hoodas101/lidkeep](https://github.com/Hoodas101/lidkeep) helps a lot. You can also support development via [GitHub Sponsors](https://github.com/sponsors/Hoodas101) or the QR codes below:

<p align="center">
  <img src="docs/donate-wechat.png" alt="WeChat Pay" width="200">&nbsp;&nbsp;
  <img src="docs/donate-alipay.jpg" alt="Alipay" width="200">
</p>
