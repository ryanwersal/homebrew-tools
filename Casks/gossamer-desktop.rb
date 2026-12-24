cask "gossamer-desktop" do
  version "0.2.1"
  sha256 "3e2a26baf5e113b9b64e71661ebccb87861a5b2dbe598d281217dd2c5891b67e"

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
