class Qorx < Formula
  desc "Local code search for coding assistants, with file and line references"
  homepage "https://github.com/bbrainfuckk/qorx"
  url "https://github.com/bbrainfuckk/qorx.git",
      tag:      "v1.0.9",
      revision: "0e0ef14cc86a867a71cca312a7373d4566f4aaba"
  license "AGPL-3.0-only"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--path", ".", "--root", prefix
  end

  test do
    assert_match "qorx 1.0.9", shell_output("#{bin}/qorx --version")
  end
end
