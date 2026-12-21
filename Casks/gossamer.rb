cask "gossamer" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.1"
  sha256 arm:   "812e50cf4dac3ab508ec0f9056c0572bf128900dd848c8cbc5f3db17af6af374",
         intel: "5ec69bc957a717152986dd001da90055ad6cb756cba5e08737ce90d09d221fa7"

  url "https://github.com/ryanwersal/gossamer/releases/download/v#{version}/gossamer_#{version}_darwin_#{arch}.tar.gz"
  name "Gossamer"
  desc "Concurrent SEO linter and link checker"
  homepage "https://github.com/ryanwersal/gossamer"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "gossamer"
end
