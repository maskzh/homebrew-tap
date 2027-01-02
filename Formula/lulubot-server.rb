class LulubotServer < Formula
  desc "Headless backend, CLI and MCP for Lulu Bot"
  homepage "https://github.com/maskzh/homebrew-tap"
  version "0.11.67"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.67/lulubot-#{version}-darwin-arm64.tar.gz"
      sha256 "2c058ce2eac52dc5dd06e80905e0a40e634766ddc234b407fbcac738cbbac809"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.67/lulubot-#{version}-linux-amd64.tar.gz"
      sha256 "807fc1675a84d4daa2c8b7337c15f1ac485fdb854226cda4d404424d3ae3b617"
    end
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.67/lulubot-#{version}-linux-arm64.tar.gz"
      sha256 "7255b883d23ea13a96e9d0344b7f9a2fceaf8e50d9e9544a40f38b9745549fe4"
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
