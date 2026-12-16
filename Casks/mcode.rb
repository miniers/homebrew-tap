cask "mcode" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.3"
  sha256 arm:   "bccab0515bb838487113667bc87b8edf9108afce57be8ab404c98cb17bc8c79f",
         intel: "b81620bb4ad9722526c8bcf081ea1cb7c7cb315e01f8eeacc65b4a719fbbcec6"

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
