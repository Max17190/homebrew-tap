class Openmax < Formula
  desc "A high-performance, self-extensible coding agent harness in Rust, optimized for prompt caching"
  homepage "https://github.com/Max17190/open-max"
  version "2026.12.11"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Max17190/open-max/releases/download/v2026.12.11/openmax-aarch64-apple-darwin.tar.xz"
      sha256 "1c3af527269497e0454e3ecf8da709ffbc9b4adccccc4d428441b6dab9ffa157"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Max17190/open-max/releases/download/v2026.12.11/openmax-x86_64-apple-darwin.tar.xz"
      sha256 "7fb4aaab3a0da7599fa2de8e5479715c6ee1cfd1077c4baa06fdfdfabc4e3fd0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Max17190/open-max/releases/download/v2026.12.11/openmax-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1fa97ca90936be89ff146bb025576d9c74e4acaf58196f3439d3f562a0bf469b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Max17190/open-max/releases/download/v2026.12.11/openmax-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1e8d5dd0c8880b7ac93df5b71a06cd41462fab8bc90d668e7a6eefb48fd33685"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "openmax"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "openmax"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "openmax"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "openmax"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
