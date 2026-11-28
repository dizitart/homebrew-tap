cask "kruftle" do
  version "0.2.14"
  sha256 "3cdeb3ecc30838b315a78d53ccb356798edfbc8b4eb9b7bd768630ebbd035432"

  url "https://github.com/dizitart/kruftle/releases/download/v#{version}/Kruftle-#{version}-macos.zip"
  name "Kruftle"
  desc "Cleans build folders with each toolchain's own clean command"
  homepage "https://kruftle.dizitart.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Kruftle.app"

  caveats <<~EOS
    Kruftle is not signed with an Apple Developer ID. If macOS refuses to open it, run:
      xattr -dr com.apple.quarantine /Applications/Kruftle.app
  EOS
end
