cask "coinbar" do
  version "1.3.0"
  sha256 "6e22d7d5b8711e291a13ff285e535df5e83ff67dbeecb210d745c14e25dcaf96"

  url "https://github.com/renkunx/coinbar/releases/download/v#{version}/CoinBar.dmg"
  name "CoinBar"
  desc "Cryptocurrency ticker in the menu bar, powered by OKX"
  homepage "https://github.com/renkunx/coinbar"

  depends_on macos: :ventura
  app "CoinBar.app"

  zap trash: [
    "~/Library/Preferences/com.coinbar.app.plist",
  ]
end
