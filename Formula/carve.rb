class Carve < Formula
  desc "Binary search, extraction, diffing, and safe patching across 24 processor families"
  homepage "https://github.com/barewordlabs/carve"
  url "https://github.com/barewordlabs/carve.git", branch: "main"
  version "1.0.0"
  license "Apache-2.0"
  head "https://github.com/barewordlabs/carve.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--path", "crates/carve-cli", *std_cargo_args
    generate_completions_from_executable(bin/"carve", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/carve --version")
    out = shell_output("printf '21040091' | #{bin}/carve undump -p | #{bin}/carve run --asm -e 'add x1, x1, #1 => add x1, x1, #2' -o - | #{bin}/carve dump -p")
    assert_equal "21080091", out.strip
  end
end
