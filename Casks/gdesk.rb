cask "gdesk" do
  version "0.3.0"
  sha256 "9fe2da0695f033da43afe47411d48822954f739817f31c395f899b8af581087c"

  url "https://github.com/epaxpax/gdesk/releases/download/v#{version}/GDesk-#{version}.zip"
  name "GDesk"
  desc "Native desktop app for Google Workspace"
  homepage "https://github.com/epaxpax/gdesk"

  depends_on macos: :tahoe

  app "GDesk.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/GDesk.app"],
        writable_paths: ["GDesk.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/Library/Caches/hu.falcsik.gdesk",
    "~/Library/Preferences/hu.falcsik.gdesk.plist",
    "~/Library/WebKit/hu.falcsik.gdesk",
  ]
end
