cask "mcode" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.38"
  sha256 arm:   "bcbfedd0dc97bc64832328e405e0b43c5dc34fbbd763a33c9b54de5b1e4d6dd2",
         intel: "a398434c90f0919a52c3e9e7b261f800003be41c54ffd9f58c8ed4bd07ebee07"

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
