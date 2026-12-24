class Xclean < Formula
  desc "Fast, safe, interactive multi-language build artifact and developer cache cleaner"
  homepage "https://github.com/okayfine996/xclean"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/okayfine996/xclean/releases/download/v0.3.0/xclean-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "c38df11ff95d1b1e519424a32957ccc3cab26129a3cdfb80056e02b8b0166a3c"
    else
      url "https://github.com/okayfine996/xclean/releases/download/v0.3.0/xclean-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "03ea3a11e788b3fc4b39e45b57a7630e8d572801b49e94320b8046a22c4ea9ad"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/okayfine996/xclean/releases/download/v0.3.0/xclean-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aca1fdc0e438061d2f1729ebaf7015543c5368c7fcf175d43ee6d3980237d590"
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
