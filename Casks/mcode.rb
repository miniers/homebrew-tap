cask "mcode" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.1"
  sha256 arm:   "684183ca854c5e113f9d6156e6da943b5f13ebfb0fed9799640d809b274b1d65",
         intel: "e77ec90235d8fac0aec09d9218a1edf55d4d26883dbcc8140fe6a180d4b2c767"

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
