class LulubotServer < Formula
  desc "Headless backend, CLI and MCP for Lulu Bot"
  homepage "https://github.com/maskzh/homebrew-tap"
  version "0.11.66"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.66/lulubot-#{version}-darwin-arm64.tar.gz"
      sha256 "b9a8770a82e306656380203a06b099894cdb36c7c8f7246fd10c76e5e01683ea"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.66/lulubot-#{version}-linux-amd64.tar.gz"
      sha256 "560445e3e8c3642d06420948f9f6ae0262740049bf370eb394fa4c4d34ed60b9"
    end
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.66/lulubot-#{version}-linux-arm64.tar.gz"
      sha256 "3e04637499f30189000eaf3ad1a9642cd4e0d06adc05fb510d692ffbff463116"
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
