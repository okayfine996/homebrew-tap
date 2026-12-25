class Xclean < Formula
  desc "Fast, safe, interactive multi-language build artifact and developer cache cleaner"
  homepage "https://github.com/okayfine996/xclean"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/okayfine996/xclean/releases/download/v0.4.0/xclean-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "7edeac371dfbc355566cef347760337650cf9b4951cb79b81fb3ad6cb545735c"
    else
      url "https://github.com/okayfine996/xclean/releases/download/v0.4.0/xclean-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "6efadb86defb2a2d2e3f0d75f0db051740ccf1aeb2989bd6d544be086c15a7b9"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/okayfine996/xclean/releases/download/v0.4.0/xclean-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "88b6e0eda17adbdbba73c54d4edf46b99f1e5729792755718fa88ed6499fd257"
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
