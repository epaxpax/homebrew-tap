cask "gdesk" do
  version "0.4.8"
  sha256 "4ebcc4f3589a5537c18d6644c8cd52ac32a162ab1db36d19fc67ff9abeb58786"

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
