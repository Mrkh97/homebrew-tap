cask "cuebar" do
  version "1.0.0"
  sha256 "ebd7243a82a09f8dca54a544f119dbe803a75823a8ff39dc4010ed31a8e96aad"

  url "https://github.com/Mrkh97/cuebar/releases/download/v#{version}/CueBar.zip"
  name "CueBar"
  desc "Floating camera-line teleprompter with live word highlighting"
  homepage "https://github.com/Mrkh97/cuebar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "CueBar.app"

  uninstall quit: "dev.cuebar.app"

  zap trash: "~/Library/Preferences/dev.cuebar.app.plist"
end
