cask "gdesk" do
  version "0.4.4"
  sha256 "ef5d61ed0ac6b1482c36528e77f620e7a77e5b7e07f8c11d6535cc67860eb110"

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
