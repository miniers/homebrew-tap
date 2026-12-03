cask "mcode" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.0"
  sha256 arm:   "65caf8b9c70dc712d2ec866a188b2dbdffb31f5df1f03b8e7835e8899b89eae9",
         intel: "64c72627a79489ed7c6601c6f7129b955e5e9a16e8c23a634c937cbcc1e0b604"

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
