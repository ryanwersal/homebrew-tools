cask "gossamer-desktop" do
  version "0.2.0"
  sha256 "44058e76c3f622a1a89189f73393354177376ebbaa231aa279347fafc5f11725"

  url "https://github.com/ryanwersal/gossamer/releases/download/v#{version}/Gossamer.app.zip"
  name "Gossamer Desktop"
  desc "Desktop interface for the Gossamer SEO linter and link checker"
  homepage "https://github.com/ryanwersal/gossamer"

  depends_on cask: "ryanwersal/tools/gossamer"
  depends_on macos: :sonoma

  app "Gossamer.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Gossamer.app"], must_succeed: false
  end

  uninstall quit: "io.github.ryanwersal.gossamer"
end
