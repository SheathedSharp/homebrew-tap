cask "bregda" do
  arch arm: "arm64"

  version "0.1.0"
  sha256 "aec248985a003d225e97ee37d50c095c2fe97619f0a19382e1ddf160ad97d46d"

  url "https://github.com/SheathedSharp/bregda/releases/download/v#{version}/Bregda-#{version}-macOS-#{arch}.zip"
  name "Bregda"
  desc "Keyboard-first default browser picker with Chrome profile switching"
  homepage "https://github.com/SheathedSharp/bregda"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Bregda.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Bregda.app"],
                   sudo: false
  end

  zap trash: "~/Library/Preferences/io.github.sheathedsharp.bregda.plist"

  caveats <<~EOS
    Bregda is ad-hoc signed rather than notarized with an Apple Developer ID.
    After opening Bregda, click its menu bar mark to set it as your default browser,
    then press ⌘2 on any link once to grant read access to Chrome's Local State folder.
  EOS
end
