class Rclean < Formula
  desc "Fast, safe, interactive Rust build artifact and Cargo cache cleaner"
  homepage "https://github.com/okayfine996/rclean"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/okayfine996/rclean/releases/download/v0.1.1/rclean-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "f30e0b5300c9a85de825450fa2369a98841627a314d98150ab3aaefffd08580e"
    else
      url "https://github.com/okayfine996/rclean/releases/download/v0.1.1/rclean-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "082a9926ed0b8c8b1665855b308dec0ad3b26989c83d6524ccffbae0f38a7d6d"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/okayfine996/rclean/releases/download/v0.1.1/rclean-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8d667d1d27b99c4827ffe8700805efe4283e94bfe9f1131a1011a01c2d8dd338"
    end
  end

  def install
    bin.install "rclean"
    generate_completions_from_executable(bin/"rclean", "completions")
  end

  test do
    assert_match "rclean #{version}", shell_output("#{bin}/rclean --version")
    project = testpath/"demo"
    (project/"src").mkpath
    (project/"target/debug").mkpath
    (project/"Cargo.toml").write("[package]\nname = \"demo\"\nversion = \"0.1.0\"\n")
    (project/"target/debug/bin").write("artifact")

    output = shell_output("#{bin}/rclean --no-config --dry-run --json #{testpath}")
    assert_match "\"matched_count\": 1", output
  end
end
