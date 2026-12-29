class LulubotServer < Formula
  desc "Headless backend, CLI and MCP for Lulu Bot"
  homepage "https://github.com/maskzh/homebrew-tap"
  version "0.11.64"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.64/lulubot-#{version}-darwin-arm64.tar.gz"
      sha256 "854096444fb1ab3a4a0b2d2de3c1f72e236cec644077c554207a6a0f78d16247"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.64/lulubot-#{version}-linux-amd64.tar.gz"
      sha256 "37d675a1044b664e02215aae2b454ce5b556fd4f78758f612c680b73d345c1f7"
    end
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.64/lulubot-#{version}-linux-arm64.tar.gz"
      sha256 "b2d5da84d73c76d7d92c0348003b4d63b7201fb186a21893bad7cb669fc7c895"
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
