cask "shrike" do
  arch arm: "arm64", intel: "x86_64"

  version "2.5.7-blake2b.2"
  sha256 arm:   "542fd88e7d197fdb9ef6fcb1733bb317055b2b3ea7b3be872efdc5e4b51d5440",
         intel: "c2074eceb42a3cafdf7799ae0de5bf9dd187f9f2eed286ab1c2560ca3bbedfb5"

  url "https://github.com/privkeyio/shrike/releases/download/v#{version}/Shrike-#{version.sub("-blake2b.", "-")}-#{arch}-unsigned.dmg"
  name "Shrike Bitcoin Wallet"
  desc "Bitcoin wallet application"
  homepage "https://shrikewallet.com/"

  depends_on :macos

  app "Shrike.app"

  uninstall quit: "io.privkey.shrike.bitcoin"

  zap trash: "~/.shrike"
end
