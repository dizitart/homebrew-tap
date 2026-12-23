cask "alpona" do
  version "0.2.0"
  sha256 "c350dc0e3055236e7ead5ad33e64721a454f8b6dffff75259e14e40976a14f57"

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
