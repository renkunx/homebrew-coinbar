# homebrew-coinbar

Homebrew tap for [CoinBar](https://github.com/renkunx/coinbar) — macOS 菜单栏加密货币行情工具。

## 安装

```bash
brew tap renkunx/coinbar
brew trust renkunx/coinbar   # Homebrew 6+ 一次性信任确认
brew install --cask coinbar
```

## 更新 / 卸载

```bash
brew upgrade --cask coinbar
brew uninstall --cask coinbar
```

Cask 由 CoinBar 的发版 CI（`.github/workflows/release.yml` 中的 `update-tap` job）在每次发版时自动更新。
