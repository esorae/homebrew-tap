class Ccsight < Formula
  desc "Claude Code session analytics TUI"
  homepage "https://github.com/esorae/ccsight"
  version "1.3.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/esorae/ccsight/releases/download/v1.3.2/ccsight-aarch64-apple-darwin.tar.gz"
      sha256 "6fec3c3766690d6888986224207e067e48be0aa2cd821d5abfa0b8df10aa5f2c"
    end
    on_intel do
      url "https://github.com/esorae/ccsight/releases/download/v1.3.2/ccsight-x86_64-apple-darwin.tar.gz"
      sha256 "2f6fab408ba4689acbf0a22ed6f329517f8afd2bc36500ca79f0ad2d88747373"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/esorae/ccsight/releases/download/v1.3.2/ccsight-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2a845ae172945232db6fe73873f1afdbe4631fa4bfe91503396868a5d48e50d1"
    end
    on_intel do
      url "https://github.com/esorae/ccsight/releases/download/v1.3.2/ccsight-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9ee63fc2d9261018dd72b5d72414245eea838011e81f2e0512f42fc4c56fe237"
    end
  end

  def install
    bin.install "ccsight"
  end

  test do
    assert_match "ccsight", shell_output("#{bin}/ccsight --help")
  end
end
