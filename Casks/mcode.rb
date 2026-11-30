cask "mcode" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.40"
  sha256 arm:   "6551c3d30355ae15b106038ad188fb323a589c38244f55b5953d0c2828be305e",
         intel: "c36eb40df64e49f34aec93341d5f055a56801e845d63696f502af48fe48b2a64"

  url "https://github.com/miniers/MCode/releases/download/v#{version}/mcode-#{version}-#{arch}.dmg"
  name "MCode"
  desc "Native desktop AI coding workbench"
  homepage "https://github.com/miniers/MCode"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MCode.app"
end
