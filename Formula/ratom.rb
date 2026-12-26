class Ratom < Formula
  desc "Minimal, embeddable Agent Harness library and CLI"
  homepage "https://github.com/DotNetAge/ratom"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.2.1/ratom-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "2c60816be66d74e3b985f46244bcfd36dd634403a55f8bb594ba47b3e81cd106"
    end
    on_intel do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.2.1/ratom-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "fbde0a626ced290827b42fc731883a0ac176d6bc89c7c4362303aa3aab11af81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.2.1/ratom-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c67359ae6c180bbbaade9391920d1809830df87181064a51c4b2a288b8592aa2"
    end
    on_intel do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.2.1/ratom-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "37b725aee3b2a6bbd438792ff681955c3ef0a0bf0c301f22c6c7ebebbd770c61"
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
