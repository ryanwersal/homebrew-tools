cask "gossamer" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.3"
  sha256 arm:   "d2d7c9208aa865b18a29fc350b8e016d40ef82e863923755528ec65eec683988",
         intel: "9d71f22dec160746380b7aa7e44f5a3ac63f31c16a73e00f486e268107d6604e"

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
