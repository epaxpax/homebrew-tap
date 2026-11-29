cask "gdesk" do
  version "0.4.1"
  sha256 "32d3a02a75ecfed837992a8d54cea2935dfb3e8665f2e9d78ab18a3408a1bb47"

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
