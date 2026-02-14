class RssFetchMcp < Formula
  desc "MCP server for fetching and reading RSS/Atom feeds"
  homepage "https://github.com/ynishi/rss-fetch"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ynishi/rss-fetch/releases/download/v0.1.0/rss-fetch-aarch64-apple-darwin.tar.xz"
      sha256 "b0d89a850e442c0518a9698571f23386e212aa40ddf64b3507c5bac99bdb707b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ynishi/rss-fetch/releases/download/v0.1.0/rss-fetch-x86_64-apple-darwin.tar.xz"
      sha256 "e03c4f51325c4219634a212a33e5e5293c0f0273a14e88fa451c30c671ac7bf6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ynishi/rss-fetch/releases/download/v0.1.0/rss-fetch-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8c81562034ab0fec10817bca4a732efb44489d3fab72a710fcf915f89350ae83"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ynishi/rss-fetch/releases/download/v0.1.0/rss-fetch-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "23d63693924c99cbe914acad5cffdf1d19fa81b688688ef5a9bdfc39980eab5b"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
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
    bin.install "rss-fetch-mcp" if OS.mac? && Hardware::CPU.arm?
    bin.install "rss-fetch-mcp" if OS.mac? && Hardware::CPU.intel?
    bin.install "rss-fetch-mcp" if OS.linux? && Hardware::CPU.arm?
    bin.install "rss-fetch-mcp" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
