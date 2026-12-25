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
      sha256 "4fd8e8391ce789678d112208ec5b44685b6dcf434a7e3aa741b5b750c478b11c"
    end
    on_intel do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.2.0/ratom-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c9eff5a7a2f0d7a1b65e74a1fc3f680ed687597ab592e531a8fa78fa302d5ff2"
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
