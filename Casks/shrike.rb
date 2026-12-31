cask "shrike" do
  arch arm: "arm64", intel: "x86_64"

  version "2.5.7-blake2b.3"
  sha256 arm:   "f6849b03b9388011d6c7a70a900812c5d605523990f3475364a49f7017d5fc0a",
         intel: "c559949e37695709fba6b256a63226eac26d10b413d16b9a3142dc614076f6bd"

  url "https://github.com/privkeyio/shrike/releases/download/v#{version}/Shrike-#{version.sub("-blake2b.", "-")}-#{arch}-unsigned.dmg"
  name "Shrike Bitcoin Wallet"
  desc "Bitcoin wallet application"
  homepage "https://shrikewallet.com/"

  depends_on :macos

  app "Shrike.app"

  uninstall quit: "io.privkey.shrike.bitcoin"

  zap trash: "~/.shrike"
end
