cask "kiln-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.7"
  sha256 arm:   "85d68498e28cacda0e8ac1dfcd07ce784159e580c0a83ce5d0e1a2996d209f5e",
         intel: "2de45e582526b714f296f7cace3762e39d8406ab4d914bba18af4a789e8727e0"

  url "https://github.com/elvisfernandesofficial/kiln-term/releases/download/v#{version}/Kiln.Terminal_#{version}_#{arch}.dmg",
      verified: "github.com/elvisfernandesofficial/kiln-term/"
  name "Kiln Terminal"
  desc "Workspace-first terminal with saved workspaces, tabs and split panes"
  homepage "https://github.com/elvisfernandesofficial/kiln-term"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Kiln Terminal.app"

  zap trash: [
    "~/Library/Application Support/dev.kiln.terminal",
    "~/Library/Caches/dev.kiln.terminal",
    "~/Library/Saved Application State/dev.kiln.terminal.savedState",
    "~/Library/WebKit/dev.kiln.terminal",
  ]

  caveats <<~EOS
    Kiln is not code-signed or notarized yet, so macOS may refuse to open it.
    If it says the developer cannot be verified, run:
      xattr -dr com.apple.quarantine "/Applications/Kiln Terminal.app"
    or right-click the app, choose Open, then Open again.
  EOS
end
