cask "mcode" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.42"
  sha256 arm:   "e4ec1d99db7857ec09db49d422a22b98ccdf4b5d16e9e3072dac9fdb91c90c5e",
         intel: "00302c281866431882a344f259af1df0039a6c6d3b6fd910f58139deb7690f76"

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
