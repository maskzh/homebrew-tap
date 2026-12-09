cask "lulubot" do
  version "0.10.32"
  sha256 "8a6b90140609b26de49350e87c4e688d01005445a5fbb2728138ebae2657ad72"

  url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-v#{version}/LuluBot.zip"
  name "LuluBot"
  name "Lulu Bot"
  desc "Menu bar hub that runs coding agents as personal bots"
  homepage "https://github.com/maskzh/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "LuluBot.app"

  # Not notarized: drop the quarantine flag so Gatekeeper doesn't block launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/LuluBot.app"]
  end

  # Quit gracefully on upgrade so Homebrew reopens the app automatically afterward;
  # keep TERM as a fallback if Automation permission blocks AppleEvent quit.
  # Do not stop herdr-core here so running agent sessions survive upgrades.
  uninstall quit:       "com.maskzh.LuluBot",
            signal:     [["TERM", "com.maskzh.LuluBot"]],
            on_upgrade: :signal

  zap trash: [
    "~/.local/state/herdr-core/lulubot",
    "~/.lulubot",
    "~/Library/Preferences/com.maskzh.LuluBot.plist",
  ]

  caveats <<~EOS
    LuluBot runs your locally installed coding agents (Claude Code, Codex or Antigravity).
    Install at least one of them before creating bots.
  EOS
end
