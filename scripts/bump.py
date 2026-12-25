#!/usr/bin/env python3
"""按 ratom 最新 Release 的 SHA256SUMS 重写 Formula/ratom.rb。

只依赖 gh（已登录）与 python3 标准库，供 .github/workflows/bump.yml 调用，
也可以在本地手动跑：`python3 scripts/bump.py v0.2.0`。
"""

import os
import pathlib
import subprocess
import sys

REPO = "DotNetAge/ratom"
# (Homebrew 平台块, 架构块) -> release 里的 Rust target triple
TARGETS = [
    ("macos", "arm", "aarch64-apple-darwin"),
    ("macos", "intel", "x86_64-apple-darwin"),
    ("linux", "arm", "aarch64-unknown-linux-gnu"),
    ("linux", "intel", "x86_64-unknown-linux-gnu"),
]

TEMPLATE = '''class Ratom < Formula
  desc "Minimal, embeddable Agent Harness library and CLI"
  homepage "https://github.com/DotNetAge/ratom"
  version "{version}"
  license "MIT"

{blocks}
  def install
    bin.install "ratom"
    doc.install "README.md", "README.zh-CN.md"
  end

  test do
    # 用法打到 stderr，且无参数时会读 stdin：重定向 /dev/null 防挂，并合并 stderr 再断言
    assert_match "用法", shell_output("#{{bin}}/ratom </dev/null 2>&1", 1)
  end
end
'''


def gh(*args: str) -> str:
    return subprocess.run(
        ["gh", *args], check=True, capture_output=True, text=True
    ).stdout


def resolve_tag() -> str:
    tag = os.environ.get("VERSION_INPUT", "").strip()
    if not tag and len(sys.argv) > 1:
        tag = sys.argv[1].strip()
    if not tag:
        tag = gh(
            "release", "view", "--repo", REPO, "--json", "tagName", "-q", ".tagName"
        ).strip()
    return tag if tag.startswith("v") else f"v{tag}"


def render_blocks(version: str, sums: dict[str, str]) -> str:
    by_os: dict[str, list[str]] = {}
    for os_name, arch, triple in TARGETS:
        artifact = f"ratom-{version}-{triple}.tar.gz"
        if artifact not in sums:
            sys.exit(f"SHA256SUMS 里找不到 {artifact}")
        url = f"https://github.com/{REPO}/releases/download/v{version}/{artifact}"
        by_os.setdefault(os_name, []).append(
            f"    on_{arch} do\n"
            f'      url "{url}"\n'
            f'      sha256 "{sums[artifact]}"\n'
            f"    end\n"
        )
    out = []
    for os_name in ("macos", "linux"):
        out.append(f"  on_{os_name} do\n{''.join(by_os[os_name])}  end\n")
    return "\n".join(out)


def main() -> None:
    tag = resolve_tag()
    version = tag.removeprefix("v")
    tmp = pathlib.Path("/tmp/ratom-{version}-sums".format(version=version))
    tmp.mkdir(parents=True, exist_ok=True)
    gh(
        "release",
        "download",
        tag,
        "--repo",
        REPO,
        "--pattern",
        "SHA256SUMS",
        "--dir",
        str(tmp),
        "--clobber",
    )
    sums: dict[str, str] = {}
    for line in (tmp / "SHA256SUMS").read_text().splitlines():
        if line.strip():
            digest, name = line.split()
            sums[name] = digest
    text = TEMPLATE.format(version=version, blocks=render_blocks(version, sums))
    path = pathlib.Path("Formula/ratom.rb")
    path.parent.mkdir(exist_ok=True)
    path.write_text(text)
    print(f"已写入 {path}（{tag}）")


if __name__ == "__main__":
    main()
