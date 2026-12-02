cask "mcode" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.43"
  sha256 arm:   "d5715fed4b80cbf7b47424748bb5d8e58a5d2f328e6ef8c8e9f4dab2472a0905",
         intel: "07704f570efaa1a9ed228d174b91566f6be13a2da9aca1bb2c92d8e6ab87a43f"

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
