class Mcpportal < Formula
  desc "Connect AI agents to an MCP Portal workspace"
  homepage "https://www.npmjs.com/package/@mcpportal/cli"
  version "0.2.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mcpportal/homebrew-tap/releases/download/v0.2.2/mcpportal-darwin-arm64.tar.gz"
      sha256 "754a59a6b33011736a741661ce4d3545325bfe53504cb8f65ad1390a51e0a21d"
    end
    on_intel do
      url "https://github.com/mcpportal/homebrew-tap/releases/download/v0.2.2/mcpportal-darwin-x64.tar.gz"
      sha256 "cdac781dbd01f9f532300aa3da2aa0ab56db7c3113373ad543940bf8661086e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpportal/homebrew-tap/releases/download/v0.2.2/mcpportal-linux-arm64.tar.gz"
      sha256 "edfd18eea794b44a3409cbeeb4d6916ce1a88e26a40bba315ee33923d7d8017e"
    end
    on_intel do
      url "https://github.com/mcpportal/homebrew-tap/releases/download/v0.2.2/mcpportal-linux-x64.tar.gz"
      sha256 "37d5039cb51a18f65f1085802ce328d3d07f98b45c8113b144a2b7aac632e5e7"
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
