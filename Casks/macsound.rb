cask "macsound" do
  version "1.0.0"
  sha256 "301563d2df7f00b1de2041bf8958e9918be26fd815cbe9105457211efa992177"

  url "https://github.com/TufaylAhmed/MacSound/releases/download/v#{version}/MacSound-#{version}.zip"
  name "MacSound"
  desc "Per-app volume mixer"
  homepage "https://tufaylahmed.com/macsound/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MacSound.app"

  # Ad-hoc signature plus quarantine is reported as a damaged app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/MacSound.app"], must_succeed: false
  end

  uninstall quit: "app.macsound.MacSound"

  zap trash: "~/Library/Preferences/app.macsound.MacSound.plist"

  caveats do
    "Requires macOS 14.4 or later."
  end
end
