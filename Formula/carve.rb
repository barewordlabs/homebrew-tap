class Carve < Formula
  desc "Binary search, extraction, diffing, and safe patching across 24 processor families"
  homepage "https://github.com/barewordlabs/carve"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/barewordlabs/carve/releases/download/v1.0.0/carve-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "fedc25eecac666d8f1c537347cf0d825df121063d334f2d8253f60b43626315d"
    else
      url "https://github.com/barewordlabs/carve/releases/download/v1.0.0/carve-1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "bf155a1daacfc4581f2560dab12e74a1b2bf9cad6466f033ff3f4e624ee72454"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/barewordlabs/carve/releases/download/v1.0.0/carve-1.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6188ad29c80c5f911ca8364909b07e68113454b1035ec3cde9b35008fc070f33"
    else
      url "https://github.com/barewordlabs/carve/releases/download/v1.0.0/carve-1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81cbd7c6324fe183164e698ea60d9d106877d41627982a9f165ba43e64594e47"
    end
  end

  def install
    bin.install "carve"
    generate_completions_from_executable(bin/"carve", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/carve --version")
    out = shell_output("printf '21040091' | #{bin}/carve undump -p | #{bin}/carve run --asm -e 'add x1, x1, #1 => add x1, x1, #2' -o - | #{bin}/carve dump -p")
    assert_equal "21080091", out.strip
  end
end
