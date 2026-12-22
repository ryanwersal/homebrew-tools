cask "gossamer" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.4"
  sha256 arm:   "5fe0735e7b6ec3502360d0d50646db5e5df951f5b2be51527e9a017215564289",
         intel: "1ef3f714e652f0dd2b5285695039829da0ad575ec8d95866280fc5319484f559"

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
