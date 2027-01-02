class LulubotServer < Formula
  desc "Headless backend, CLI and MCP for Lulu Bot"
  homepage "https://github.com/maskzh/homebrew-tap"
  version "0.11.69"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.69/lulubot-#{version}-darwin-arm64.tar.gz"
      sha256 "564a9549fd1c3c132ea99f1d379223af77466d22274754420226c724ef9ed022"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.69/lulubot-#{version}-linux-amd64.tar.gz"
      sha256 "a2147c70b3cbca4bcea1a466beb5d45fd4bf54be0a939311dbb9871ce082fd32"
    end
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.69/lulubot-#{version}-linux-arm64.tar.gz"
      sha256 "b56b9e96142559a58a921c611179791aa4af4fa0915e181b30176cd76bb9bf28"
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
