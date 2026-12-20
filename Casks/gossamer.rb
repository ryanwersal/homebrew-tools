cask "gossamer" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0"
  sha256 arm:   "ea2fdbb0c154a09fbd2f2fc855bdbeb55141a6a34a5ed2956d1c90370e984382",
         intel: "b9221dfc25af58aff566f3b0860150c98ab4ffa56c9e6def80d01d7863543249"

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
