cask "kirp" do
  version "0.1.1"
  sha256 "643ab37b34eab9716ab0f06d60d5576fdec92d2cc3ac19d954fc12b8369cb2c1"

  url "https://github.com/enercif/kirp/releases/download/v#{version}/kirp-#{version}.dmg"
  name "kirp"
  desc "Share just a region of the screen in any call"
  homepage "https://github.com/enercif/kirp"

  depends_on macos: :tahoe

  app "kirp.app"

  # Not notarized yet, so macOS would block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/kirp.app"], must_succeed: false
  end

  uninstall quit: "enercif.kirp"

  zap trash: [
    "~/Library/Application Scripts/enercif.kirp",
    "~/Library/Containers/enercif.kirp",
  ]
end
