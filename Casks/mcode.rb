cask "mcode" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.2"
  sha256 arm:   "8895dc144d8359a6c4706b3a2cfda6f762c63d0b17aa0dd23a180cb48815b5ae",
         intel: "f4aa0865e9b302735f91ba6efbed193a9fe1164065eb6dc094b80ec4dfc85430"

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
