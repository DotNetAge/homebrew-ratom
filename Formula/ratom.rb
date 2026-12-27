class Ratom < Formula
  desc "Minimal, embeddable Agent Harness library and CLI"
  homepage "https://github.com/DotNetAge/ratom"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.2.2/ratom-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "5da957a20e94ac988c24d9a116d26a51439b959899fac582cfb03ebe8a1d049b"
    end
    on_intel do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.2.2/ratom-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "5c6aec31bdc7159078481b54f5c06672c28a99a5b6bc0534631fc3eaf03e738f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.2.2/ratom-0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "def856ad475aff879faa1db8cebaeb3db8baa35074fe96d2026832867df176a8"
    end
    on_intel do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.2.2/ratom-0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4939c18d10bc85a12dba1d5f06bb574c4e34ded5ba94aa49ce21324ebabd4114"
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
