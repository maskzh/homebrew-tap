cask "lulubot" do
  version "0.3.1"
  sha256 "5e3091ef999bf544fd9112803f45f4ffc326845e1666a05a5503385529342821"

  url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-v#{version}/LuluBot.zip"
  name "LuluBot"
  name "鹿鹿"
  desc "Menu bar hub that runs coding agents as personal bots"
  homepage "https://github.com/maskzh/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "LuluBot.app"

  # Not notarized: drop the quarantine flag so Gatekeeper doesn't block launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/LuluBot.app"]
  end

  # The app only hides to the menu bar on a normal quit, so stop its herdr-core and terminate it explicitly.
  uninstall script: {
              executable:   "/usr/bin/env",
              args:         ["HC_SESSION=lulubot", "#{appdir}/LuluBot.app/Contents/Helpers/Herdr Core.app/Contents/MacOS/herdr-core", "server", "stop"],
              must_succeed: false,
            },
            signal: [["TERM", "com.maskzh.LuluBot"]]

  zap trash: [
    "~/.lulubot",
    "~/.local/state/herdr-core/lulubot",
    "~/Library/Preferences/com.maskzh.LuluBot.plist",
  ]

  caveats <<~EOS
    LuluBot runs your locally installed coding agents (Claude Code, Codex or Antigravity).
    Install at least one of them before creating bots.
  EOS
end
