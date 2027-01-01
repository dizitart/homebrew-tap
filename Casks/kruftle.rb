cask "kruftle" do
  version "0.2.21"
  sha256 "8ff6beb5b7f31a1dc4169dec9f343122f81f371e3397331859281998a4b9981e"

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
