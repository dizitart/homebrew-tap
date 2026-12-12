cask "kruftle" do
  version "0.2.18"
  sha256 "2709cbffa2dd8c634eff742a36927772d2f83e3c90d89b8ce66b3a0b854ba81e"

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
