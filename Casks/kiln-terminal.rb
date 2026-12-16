cask "kiln-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.9"
  sha256 arm:   "88eb59ca66ac036801cde8bd3a1e0eb9c036c223ed8199479894f3c5e0ad16a4",
         intel: "45dfd1bb0e8dae34c670297ff8b68f60676e77f1afbe329795a2be8881d913e8"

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
