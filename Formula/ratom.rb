class Ratom < Formula
  desc "Minimal, embeddable Agent Harness library and CLI"
  homepage "https://github.com/DotNetAge/ratom"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.4.1/ratom-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "61b2c3cfdd77b0e4febc233f9d0bf94c7a600d6ceda7dfa9fec334045236dbee"
    end
    on_intel do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.4.1/ratom-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "e26479fe0d2e91cee8ef6bd746afd3d6bf1bde6473393bb38b8f023c44d7bb23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.4.1/ratom-0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "026cf37261c32832395837946d979fe906d2cbec1caadfef914e7872e5182e0f"
    end
    on_intel do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.4.1/ratom-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "604b4e467b5931ecbe0787c0bdf4d7518f998038e171b1af178308b0251d1c8f"
    end
  end

  def install
    bin.install "ratom"
    doc.install "README.md", "README.zh-CN.md"
  end

  test do
    # 用法打到 stderr，且无参数时会读 stdin：重定向 /dev/null 防挂，并合并 stderr 再断言
    assert_match "用法", shell_output("#{bin}/ratom </dev/null 2>&1", 1)
  end
end
