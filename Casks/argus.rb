cask "argus" do
  version "0.1.0"
  sha256 "761d4d80c96d811980f5003816b9207f994ecb554325423ea96ed419126f4148"

  url "https://github.com/ryanwersal/argus/releases/download/v#{version}/Argus-#{version}-arm64.zip"
  name "Argus"
  desc "Menu bar system monitor"
  homepage "https://github.com/ryanwersal/argus"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Argus.app"

  caveats <<~EOS
    Argus 0.1.0 is ad hoc signed. If macOS blocks the first launch, use
    Open Anyway in System Settings → Privacy & Security to allow this app.
  EOS
end
