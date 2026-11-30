cask "mcode" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.39"
  sha256 arm:   "6cee5e5b2c161a4e49a469f1c14b9967c30ffb97ac5b6bead56c322e020abde1",
         intel: "1b649501018c945bb5aec2c6f11ade5faf16bfa49d4d8f93d89e4c30ce0031fc"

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
