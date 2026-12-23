class Xclean < Formula
  desc "Fast, safe, interactive multi-language build artifact and developer cache cleaner"
  homepage "https://github.com/okayfine996/xclean"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/okayfine996/xclean/releases/download/v0.2.0/xclean-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "6e12b3eedd8256b5a103498aba8a6aa41292fc28d751c9213f6c7f00e412d5eb"
    else
      url "https://github.com/okayfine996/xclean/releases/download/v0.2.0/xclean-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "57d7de4e9dfb05b7a25bdd1201a3939c44204295227ce2f772a5f175171a6a3c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/okayfine996/xclean/releases/download/v0.2.0/xclean-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c2ce5e8ac344c4d97e7edfdeaf5c049aa0cbc63848da9c0f06e5d0532b7daf9"
    end
  end

  def install
    bin.install "xclean"
    generate_completions_from_executable(bin/"xclean", "completions")
  end

  test do
    assert_match "xclean #{version}", shell_output("#{bin}/xclean --version")
    project = testpath/"demo"
    (project/"src").mkpath
    (project/"target/debug").mkpath
    (project/"Cargo.toml").write("[package]\nname = \"demo\"\nversion = \"0.1.0\"\n")
    (project/"target/debug/bin").write("artifact")

    output = shell_output("#{bin}/xclean --no-config --dry-run --json #{testpath}")
    assert_match "\"matched_count\": 1", output
  end
end
