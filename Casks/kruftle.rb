cask "kruftle" do
  version "0.2.13"
  sha256 "ff478c7b6764e868e1102820c0874d6697e1d6821561f7cc3334b8ac9a1d51cc"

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
