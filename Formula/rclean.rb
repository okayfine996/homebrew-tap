class Rclean < Formula
  desc "Fast, safe, interactive Rust build artifact and Cargo cache cleaner"
  homepage "https://github.com/okayfine996/rclean"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/okayfine996/rclean/releases/download/v0.1.2/rclean-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "fda9bc88a365785b2574fcf44591358c886152dde40bfdf83e06c2367e21b932"
    else
      url "https://github.com/okayfine996/rclean/releases/download/v0.1.2/rclean-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "7703d3128b9036c4fe1f544f647e8227d239dc458ceb02f2e0de6500e522a132"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/okayfine996/rclean/releases/download/v0.1.2/rclean-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e129604773103424a7da88e18d7a322437c8f5f7be009214f5996fae6fdafb2"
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
