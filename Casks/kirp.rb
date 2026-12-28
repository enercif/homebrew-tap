cask "kirp" do
  version "0.1.3"
  sha256 "cbf7f0b0febe9b3146f9ad1f7558c87910b306cdd884848e8198c195d7a5cfb6"

  url "https://github.com/enercif/Kirp/releases/download/v#{version}/kirp-#{version}.dmg"
  name "Kirp"
  desc "Share just a region of the screen in any call"
  homepage "https://github.com/enercif/Kirp"

  depends_on macos: :tahoe

  app "Kirp.app"

  # Not notarized yet, so macOS would block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Kirp.app"], must_succeed: false
  end

  uninstall quit: "enercif.kirp"

  zap trash: [
    "~/Library/Application Scripts/enercif.kirp",
    "~/Library/Containers/enercif.kirp",
  ]
end
