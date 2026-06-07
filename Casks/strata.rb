# Homebrew Cask — 放到你的 tap repo 的 Casks/strata.rb
# version / sha256 由 scripts/make-zip.sh（或 release.sh）產生後填入。
# zip 放在「公開的 tap repo」的 Releases（因程式碼 repo 為私有）。
cask "strata" do
  version "0.0.1"
  sha256 "PUT_SHA256_FROM_make-zip.sh_HERE"

  url "https://github.com/xiantank/homebrew-tap/releases/download/v#{version}/Strata-#{version}.zip"
  name "Strata"
  desc "Native macOS database client (SQLite / PostgreSQL / MySQL)"
  homepage "https://github.com/xiantank/homebrew-tap"

  app "Strata.app"

  # App 為 ad-hoc 簽章（未付費 Apple 公證）。安裝後移除 quarantine，使用者免手動操作即可開啟。
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Strata.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Strata",
  ]
end
