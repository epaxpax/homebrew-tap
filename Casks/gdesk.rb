cask "gdesk" do
  version "0.3.0"
  sha256 "9fe2da0695f033da43afe47411d48822954f739817f31c395f899b8af581087c"

  url "https://github.com/epaxpax/gdesk/releases/download/v#{version}/GDesk-#{version}.zip"
  name "GDesk"
  desc "Native macOS desktop app for Google Workspace"
  homepage "https://github.com/epaxpax/gdesk"

  depends_on macos: ">= :tahoe"

  app "GDesk.app"

  caveats <<~EOS
    GDesk is not notarized. On first launch, allow it in System Settings > Privacy & Security,
    or run: xattr -dr com.apple.quarantine /Applications/GDesk.app
  EOS

  zap trash: [
    "~/Library/Caches/hu.falcsik.gdesk",
    "~/Library/Preferences/hu.falcsik.gdesk.plist",
    "~/Library/WebKit/hu.falcsik.gdesk",
  ]
end
