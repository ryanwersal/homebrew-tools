# Updated by sendgrid-cli's release workflow.
cask "sendgrid-cli" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0"
  sha256 arm:   "312aaf2fb5976d9ae6398165304d3f7d617e21d2220a3705b3faeb270f6903c1",
         intel: "fe57943d31842be195d7b35ea3a595835ed3622773551b1e803bd1bdcb6c2f0f"

  url "https://github.com/ryanwersal/sendgrid-cli/releases/download/v#{version}/sg_#{version}_darwin_#{arch}.tar.gz"
  name "SendGrid CLI"
  desc "Read-only SendGrid email logs and delivery analytics"
  homepage "https://github.com/ryanwersal/sendgrid-cli"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  binary "sg"
  bash_completion "sg.bash"
  zsh_completion "_sg"
  fish_completion "sg.fish"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "sg"], chdir: ".", must_succeed: false
    end
  end
end
