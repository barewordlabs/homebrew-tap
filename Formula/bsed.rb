class Bsed < Formula
  desc "Binary search, extraction, diffing, and safe patching across 7 mainstream ISAs"
  homepage "https://github.com/barewordlabs/bsed"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/barewordlabs/bsed/releases/download/v1.1.0/bsed-1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "a0ee227ba4e1053ffb29b7883c51391f04d7a058d12ad34f3b100b7bb3b20782"
    else
      url "https://github.com/barewordlabs/bsed/releases/download/v1.1.0/bsed-1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "7643107bb7f2a2e27a0d843bc593a5ae7668326edacef8d077b18d7b5767b18f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/barewordlabs/bsed/releases/download/v1.1.0/bsed-1.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "611f9fbb175d3003160f09c414bf8c41e2920a05d62c205de7b0021f5c6368b2"
    else
      url "https://github.com/barewordlabs/bsed/releases/download/v1.1.0/bsed-1.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d09ef5f0ecc9dc7d765bd4cae587a9db7a61569a10586b21353241432093723e"
    end
  end

  def install
    bin.install "bsed"
    generate_completions_from_executable(bin/"bsed", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bsed --version")
    out = shell_output("printf '21040091' | #{bin}/bsed undump -p | #{bin}/bsed run --asm -e 'add x1, x1, #1 => add x1, x1, #2' -o - | #{bin}/bsed dump -p")
    assert_equal "21080091", out.strip
  end
end
