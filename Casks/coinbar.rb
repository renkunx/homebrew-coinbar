cask "coinbar" do
  version "1.5.1"
  sha256 "986b2608cfc8d3252fd798d2ec48d309ca945865b69ce39fa21b3251ef57d09f"

  url "https://github.com/renkunx/coinbar/releases/download/v#{version}/CoinBar.dmg"
  name "CoinBar"
  desc "Cryptocurrency ticker in the menu bar, powered by OKX"
  homepage "https://github.com/renkunx/coinbar"

  depends_on macos: :ventura
  caveats <<~EOS
    CoinBar 为 ad-hoc 签名且未经 Apple 公证，首次打开时 macOS Gatekeeper
    会提示「无法检查它是否包含恶意软件」。

    在「应用程序」中对 CoinBar 右键（或按住 Control 点击），选择「打开」，
    再点「打开」确认即可。仅需操作一次。

    已安装的应用也可以直接清除隔离标记：
      xattr -dr com.apple.quarantine /Applications/CoinBar.app
  EOS
  app "CoinBar.app"

  zap trash: [
    "~/Library/Preferences/com.coinbar.app.plist",
  ]
end
