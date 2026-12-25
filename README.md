# DotNetAge/ratom tap

Homebrew formulae for [ratom](https://github.com/DotNetAge/ratom) — a minimal, embeddable Agent Harness library and CLI for Rust.

```bash
brew install DotNetAge/ratom/ratom
```

`brew install DotNetAge/ratom/ratom` is equivalent to `brew tap DotNetAge/ratom` followed by `brew install ratom`.

## Formula

`Formula/ratom.rb` installs the prebuilt binary from GitHub Releases:

| Platform | Release target |
|---|---|
| macOS Apple Silicon | `aarch64-apple-darwin` |
| macOS Intel | `x86_64-apple-darwin` |
| Linux arm64 | `aarch64-unknown-linux-gnu` |
| Linux x86_64 | `x86_64-unknown-linux-gnu` |

Nothing is compiled locally. The formula carries the `url` and `sha256` for each platform, taken from the release's `SHA256SUMS`.

## Updating

`Formula/ratom.rb` is generated, not hand-edited. `.github/workflows/bump.yml` re-reads the latest ratom release daily and commits a new formula when the version or checksums change. To bump immediately:

```bash
gh workflow run bump.yml --repo DotNetAge/ratom   # 或在本仓库页面点 Run workflow
python3 scripts/bump.py v0.2.0                    # 本地按指定版本重写
```

## Other installation routes

```bash
cargo install ratom                     # 从源码编译
cargo binstall ratom                    # 直接取 Release 二进制
sudo apt install ./ratom_0.2.0-1_amd64.deb   # Linux 单包安装
```

APT 源见 ratom 仓库 README。

## License

The formula follows ratom's MIT license.
