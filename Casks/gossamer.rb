cask "gossamer" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7"
  sha256 arm:   "e2f4197cdb85e8b6e67af99a1d594110312113e84cf6ee9b94bc2648707719a7",
         intel: "e2908681739febafc86353e1c01dcc8c4776291aae6ddba40acc3519bd0f43bf"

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
