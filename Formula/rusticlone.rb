class Rusticlone < Formula
  desc "Scheduled 3-2-1-1-0 backups for desktops and servers built on rustic profiles, with UI and notifications"
  homepage "https://alphajack.github.io/rusticlone"
  version "2.1.1"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/AlphaJack/rusticlone/releases/download/v2.1.1/rusticlone-aarch64-apple-darwin.tar.gz"
    sha256 "dcbdb5d0894f93d5268e1e9164150499df0461ecd4fff950fca3c2c1389d6a96"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/AlphaJack/rusticlone/releases/download/v2.1.1/rusticlone-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c3ad20bf2ab5b9ab78e60b59bdaddeb7ca6a1dcf2d9bc2431e1cad71b09c9286"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AlphaJack/rusticlone/releases/download/v2.1.1/rusticlone-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dcdda96bfd953d82567639c600f5e3750bfd2d754f4e548d72fba90bb649aa20"
    end
  end
  license "AGPL-3.0-or-later"
  depends_on "rustic"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-pc-windows-gnu":              {},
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
      bin.install "rusticlone"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "rusticlone"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "rusticlone"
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
