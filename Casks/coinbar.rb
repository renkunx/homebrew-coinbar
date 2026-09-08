cask "coinbar" do
  version "1.2.0"
  sha256 "5bb5c6c6a223c595b8f842d11020d237227a54efe24d63d8d51813b9fdd94cf1"

  url "https://github.com/renkunx/coinbar/releases/download/v#{version}/CoinBar.dmg",
      verified: "github.com/renkunx/coinbar/"
  name "CoinBar"
  desc "Cryptocurrency ticker in the menu bar, powered by OKX"
  homepage "https://github.com/renkunx/coinbar"

  depends_on macos: ">= :ventura"
  app "CoinBar.app"

  zap trash: [
    "~/Library/Preferences/com.coinbar.app.plist",
  ]
end
