cask "airi" do
  arch arm: "arm64", intel: "x64"

  version :latest
  sha256 :no_check

  url "https://github.com/moeru-ai/airi/releases/latest/download/AIRI-#{version}-darwin-#{arch}.dmg",
      verified: "github.com/moeru-ai/airi/"
  name "AIRI"
  desc "AI VTuber application, similar to Neuro-sama"
  homepage "https://airi.moeru.ai/"

  app "AIRI.app"

  # The application is not notarized by Apple yet, so you may need to clear the quarantine attribute.
  caveats do
    <<~EOS
      If you receive a "damaged" or "can't be opened" error, run the following command:
      sudo xattr -c '/Applications/AIRI.app'
    EOS
  end

  zap trash: [
    "~/Library/Application Support/airi",
    "~/Library/Preferences/moeru-ai.airi.plist",
    "~/Library/Saved Application State/moeru-ai.airi.savedState",
  ]
end
