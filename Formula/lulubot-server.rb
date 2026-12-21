class LulubotServer < Formula
  desc "Headless backend, CLI and MCP for Lulu Bot"
  homepage "https://github.com/maskzh/homebrew-tap"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.2.0/lulubot-#{version}-darwin-arm64.tar.gz"
      sha256 "4d5f1e6a86af5a4be59b00b19c9b248d11a9824cf1dd302914e5fea27d0105d5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.2.0/lulubot-#{version}-linux-amd64.tar.gz"
      sha256 "dc265f4f407409fcd9dce7e2a6bb8c109c744e50a772bc76952659911b194978"
    end
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.2.0/lulubot-#{version}-linux-arm64.tar.gz"
      sha256 "bc0d566dc2a06dbba69744c5ce105af10b059a68b91e7500d23ea9a228e386ee"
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
