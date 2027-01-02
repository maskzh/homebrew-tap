class LulubotServer < Formula
  desc "Headless backend, CLI and MCP for Lulu Bot"
  homepage "https://github.com/maskzh/homebrew-tap"
  version "0.11.68"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.68/lulubot-#{version}-darwin-arm64.tar.gz"
      sha256 "bb00939a5de2874c5026882e908011b8381d5abae84e35231d741b1fabea0455"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.68/lulubot-#{version}-linux-amd64.tar.gz"
      sha256 "27c8efde6f988809a5b7d819277cba5a1ce0c164fff4adfb49977c6a191c0e64"
    end
    on_arm do
      url "https://github.com/maskzh/homebrew-tap/releases/download/lulubot-server-v0.11.68/lulubot-#{version}-linux-arm64.tar.gz"
      sha256 "c7e33e01187d9579889209c710ac7adb1b76740a243d302d280b21d06f1ff412"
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
