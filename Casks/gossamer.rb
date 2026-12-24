cask "gossamer" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0"
  sha256 arm:   "1bddd0db92371c1613983e015bc6bd30a46f04313740d4cb96814989c8979dfa",
         intel: "ca41c9c97e75f08b0de70e49e872e270306f6b4441d905ccfbc079b66fae2abf"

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
