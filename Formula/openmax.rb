class Openmax < Formula
  desc "A high-performance, self-extensible coding agent harness in Rust, optimized for prompt caching"
  homepage "https://github.com/Max17190/open-max"
  version "2026.12.13"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Max17190/open-max/releases/download/v2026.12.13/openmax-aarch64-apple-darwin.tar.xz"
      sha256 "431ed720bb82cba11ff5d05abf2edc891d0104303709f6a5dd9728f24eef6f45"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Max17190/open-max/releases/download/v2026.12.13/openmax-x86_64-apple-darwin.tar.xz"
      sha256 "7d07d9882bfcb5d2898bde22dacdfab2e3573936a03f7ec43c1564d9a6abc770"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Max17190/open-max/releases/download/v2026.12.13/openmax-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a44e950d4f96f0d9c2fa616a2c3ddd604fd65cb36885adb174fa4f1130c9643a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Max17190/open-max/releases/download/v2026.12.13/openmax-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f48a6fbf41730f69c41ff9e6ff7bd9e35c0d1c9243684269e7518fcbc5ac3c7a"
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
