cask "strata" do
  version "0.0.1"
  sha256 "478279eea3b9fb45c9a59507ba91f9ddc0ea43bed2c7f32536f84843880653ac"

  url "https://github.com/xiantank/homebrew-tap/releases/download/v#{version}/Strata-#{version}.zip"
  name "Strata"
  desc "Database client for SQLite, PostgreSQL and MySQL"
  homepage "https://github.com/xiantank/homebrew-tap"

  depends_on macos: ">= :ventura"

  app "Strata.app"

  # App 為 ad-hoc 簽章（未付費 Apple 公證）。安裝後移除 quarantine，使用者免手動操作即可開啟。
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Strata.app"],
                   sudo: false
  end

  zap trash: "~/Library/Application Support/Strata"
end
