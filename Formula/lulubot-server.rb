class LulubotServer < Formula
  desc "Headless backend, CLI and MCP for Lulu Bot"
  homepage "https://github.com/maskzh/homebrew-tap"
  version "0.11.65"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.65/lulubot-#{version}-darwin-arm64.tar.gz"
      sha256 "63801275114b03124a60dee2c81b6b7571c65bfed2e6c4c79cde453eb1894115"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.65/lulubot-#{version}-linux-amd64.tar.gz"
      sha256 "94dc3ff6ea23ed38bcca14521ece6b1a4beba595a50d4c580c0e291b01bb7fac"
    end
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.65/lulubot-#{version}-linux-arm64.tar.gz"
      sha256 "ef844fe78537129d02e1941ec033329fa9e3d989881ab98400c1a879a62805fe"
    end
  end

  def install
    bin.install "lulubot"
  end

  test do
    assert_match "lulubot #{version}", shell_output("#{bin}/lulubot --version")
  end

  def caveats
    <<~EOS
      在 macOS 上直接运行 lulubot server 会占用 ~/.lulubot/run/server.sock，与 LuluBot.app 内置服务冲突；
      只用 CLI 子命令（status / tasks / send）或先退出 LuluBot 再启动独立 server。
    EOS
  end
end
