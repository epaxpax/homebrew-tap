cask "gdesk" do
  version "0.4.5"
  sha256 "2f1fc6daf2bb7a7984b5c6634a789bc4d7e441a3660f65538763fe4d714512e1"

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
