cask "mcode" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.41"
  sha256 arm:   "08f9775b3102f219a50e69c1b4f78ba2186485b7cec48ffedca0f3cea6b73bbe",
         intel: "91ddbdb567babb6f9cf6c060c93651f760a74f3e990fac7b88656ba3b32731c5"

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
