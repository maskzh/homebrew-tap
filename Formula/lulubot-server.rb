class LulubotServer < Formula
  desc "Headless backend, CLI and MCP for Lulu Bot"
  homepage "https://github.com/maskzh/homebrew-tap"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.3.0/lulubot-#{version}-darwin-arm64.tar.gz"
      sha256 "ec984ec6f136a3fb6038e23c75a9e4d26a7f1fee47afcf2d0e102f70a4a847b9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.3.0/lulubot-#{version}-linux-amd64.tar.gz"
      sha256 "7e35fe2a9258a134744414f8ee0cba23e53b78fd39f35d9d043508b1b82357eb"
    end
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.3.0/lulubot-#{version}-linux-arm64.tar.gz"
      sha256 "9aa256ca8538edd16abb5623dc85ebdc74e4ef7e1c088b2d285443d795d7f564"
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
