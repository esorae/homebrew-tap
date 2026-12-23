class Ccsight < Formula
  desc "Claude Code session analytics TUI"
  homepage "https://github.com/esorae/ccsight"
  version "1.3.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/esorae/ccsight/releases/download/v1.3.3/ccsight-aarch64-apple-darwin.tar.gz"
      sha256 "d54f415cf23ba6bf208c11289eb3c96be5b8415a67e35371e2e252b1baac5118"
    end
    on_intel do
      url "https://github.com/esorae/ccsight/releases/download/v1.3.3/ccsight-x86_64-apple-darwin.tar.gz"
      sha256 "410ca0282688b80d44ed6b0d25a73ccde82d5dc1f379ff590a4ee12f07ed3cb5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/esorae/ccsight/releases/download/v1.3.3/ccsight-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f87abe1e8233a293e92012d31584934d1b2ecc565101f52be2c1ac3641c9548"
    end
    on_intel do
      url "https://github.com/esorae/ccsight/releases/download/v1.3.3/ccsight-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "615825a6564fbdc941dfd4d599b8db42916f7e806714ee497c0aaf1244f4087d"
    end
  end

  def install
    bin.install "ccsight"
  end

  test do
    assert_match "ccsight", shell_output("#{bin}/ccsight --help")
  end
end
