cask "gossamer" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.2"
  sha256 arm:   "f5f8355cef51eb20dce8648c651dd660b0214b11039a9a1233d26165212088ec",
         intel: "b00d82add757f1d528a3e35ccb9797751a7b6a2852789c513f133231f9e51968"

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
