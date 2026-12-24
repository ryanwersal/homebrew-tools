cask "gossamer" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.1"
  sha256 arm:   "0c10cb54e962f890d07edb32d9f8102e199eb3cc04b7c40b3fffa7b1cc1841ab",
         intel: "754822a95d7dc38d9252c5c56ed4bd458146b600b2f39187ee709d4b36ce55cd"

  url "https://github.com/ryanwersal/gossamer/releases/download/v#{version}/gossamer_#{version}_darwin_#{arch}.tar.gz"
  name "Gossamer"
  desc "Concurrent SEO linter and link checker"
  homepage "https://github.com/ryanwersal/gossamer"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "gossamer"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{staged_path}}/gossamer"], must_succeed: false
    end
  end
end
