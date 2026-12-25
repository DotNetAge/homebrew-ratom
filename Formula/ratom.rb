class Ratom < Formula
  desc "Minimal, embeddable Agent Harness library and CLI"
  homepage "https://github.com/DotNetAge/ratom"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.2.0/ratom-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "e55024ef6b07b8dea1e1a98a7f3921b19dcfe4b83e9271bad7a9c9f38838bfd4"
    end
    on_intel do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.2.0/ratom-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "edcb0d6f9bbaffe2503d1976f3c29e915019783f8b6c8a1b818483a8b4e158dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.2.0/ratom-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1afd7c0127026d75c3a10c16aa38f971cc068db895b33b35ec8d72148218410"
    end
    on_intel do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.2.0/ratom-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8022a0eaf15fee0846f59a50e7b988ff5785e7c872a0401e5d30fbfb71c34370"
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
