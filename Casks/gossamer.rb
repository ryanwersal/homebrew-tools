cask "gossamer" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6"
  sha256 arm:   "1a4728fdddf9286975147719a42f0f932bc676583e3eb3849138390c4d2f23aa",
         intel: "62a6882149bdb72e075f5606a32889bb9e7586384206c8d8adf38afaaa36a99b"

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
