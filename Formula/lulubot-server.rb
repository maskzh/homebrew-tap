class LulubotServer < Formula
  desc "Headless backend, CLI and MCP for Lulu Bot"
  homepage "https://github.com/maskzh/homebrew-tap"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.1.0/lulubot-#{version}-darwin-arm64.tar.gz"
      sha256 "f77784152033418551e4ace363c5ab00382fd208e28ef52c0adc50f3e05e8cfc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.1.0/lulubot-#{version}-linux-amd64.tar.gz"
      sha256 "251eb60832f84a6fc9a08b1420a6297242cbe610fb3694efa73d802f447ff4ff"
    end
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.1.0/lulubot-#{version}-linux-arm64.tar.gz"
      sha256 "ddcb8bdbce17b0ea10f27eb450f1facf2259c6a8eda9b5852c807662fc0cee05"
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
