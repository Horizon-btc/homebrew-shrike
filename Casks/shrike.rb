cask "shrike" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.5.7"
  sha256 arm:   "f591ab7f367f89154dba31a6ca226e300cb8357228bbdbd7f7d92acb1ff4e281",
         intel: "50053acd8d7974c208d510328da26f34dd121f8fd7a37c00e4c91978e75b6053"

  url "https://github.com/sparrowwallet/sparrow/releases/download/#{version}/Sparrow-#{version}-#{arch}.dmg"
  url "https://github.com/privkeyio/shrike/releases/download/v#{version}-blake2b.1/Shrike-#{version}-1-#{arch}-unsigned.dmg"
  name "Shrike Bitcoin Wallet"
  desc "Bitcoin wallet application"
  homepage "https://shrikewallet.com"

  depends_on :macos

  app "Shrike.app"

  uninstall quit: "io.privkey.shrike.bitcoin"

  zap trash: "~/.shrike"
end