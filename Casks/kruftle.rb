cask "kruftle" do
  version "0.2.16"
  sha256 "be848e748bb837bb4daeb707ff63ab0df618811cd1ce47fef940589206326717"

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
