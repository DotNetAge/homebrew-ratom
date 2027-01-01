class Ratom < Formula
  desc "Minimal, embeddable Agent Harness library and CLI"
  homepage "https://github.com/DotNetAge/ratom"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.4.0/ratom-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "b881ae8533ac5bf83bbe8ec71e001f1962bdfac2edfb279c213c54e5848bb6e7"
    end
    on_intel do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.4.0/ratom-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "ad5cd94a0a9f996b53f2c33a8d534ca21fb72d14de48eb26fe68a4f717031e81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.4.0/ratom-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "35803242d928f8e63369d6f8df123948f7b90158c9ed978fa08f6da9e3fa8347"
    end
    on_intel do
      url "https://github.com/DotNetAge/ratom/releases/download/v0.4.0/ratom-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3da33fd6bd1e5957f1bda7e565b790f7e52a4bf349e11d677cd9f48dfedf597e"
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
