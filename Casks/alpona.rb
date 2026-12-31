cask "alpona" do
  version "0.3.0"
  sha256 "60b8c513a226125353c913baa7f1567734af089ca31a945da5083e179ea79a9b"

  url "https://github.com/dizitart/alpona/releases/download/v#{version}/alpona-#{version}-macos.zip"
  name "Alpona"
  desc "Disk map and cleaner that shows every path before it removes anything"
  homepage "https://alpona.dizitart.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Alpona.app"
  binary "#{appdir}/Alpona.app/Contents/MacOS/alpona"

  zap trash: [
    "~/Library/Application Support/Alpona",
    "~/Library/Preferences/com.dizitart.alpona.plist",
  ]

  caveats <<~EOS
    Alpona is not signed with an Apple Developer ID. If macOS refuses to open it, run:
      xattr -dr com.apple.quarantine #{appdir}/Alpona.app
  EOS
end
