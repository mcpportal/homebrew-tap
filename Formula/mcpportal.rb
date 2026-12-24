class Mcpportal < Formula
  desc "Connect AI agents to an MCP Portal workspace"
  homepage "https://www.npmjs.com/package/@mcpportal/cli"
  version "0.2.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mcpportal/homebrew-tap/releases/download/v0.2.1/mcpportal-darwin-arm64.tar.gz"
      sha256 "83a9dbb26212b4cf414803ab7ed307299ee0372907998fee913cded61626ce43"
    end
    on_intel do
      url "https://github.com/mcpportal/homebrew-tap/releases/download/v0.2.1/mcpportal-darwin-x64.tar.gz"
      sha256 "2f19f22c42eb30e9874ffd081cc2706464323cc1cf5c4ac652daf150ceaadc97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpportal/homebrew-tap/releases/download/v0.2.1/mcpportal-linux-arm64.tar.gz"
      sha256 "ceb323ba87fd2114d13198807c13e54f0a1f6141e66aeb6f4e9f40f11713c373"
    end
    on_intel do
      url "https://github.com/mcpportal/homebrew-tap/releases/download/v0.2.1/mcpportal-linux-x64.tar.gz"
      sha256 "6fac4a0042aa8cc2da86693861ddaa76cd560577d6751296126a0b3f4b9782a3"
    end
  end

  def install
    bin.install "mcpportal"
    prefix.install "LICENSE.txt", "THIRD-PARTY.txt"
  end

  test do
    assert_equal "mcpportal #{version}", shell_output("#{bin}/mcpportal version").strip
  end
end
