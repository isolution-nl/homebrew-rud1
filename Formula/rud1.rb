# SPDX-License-Identifier: MIT
# rud1 0.2.0, made by tools/release.sh from commit c6621e3
class Rud1 < Formula
  desc "Mostly functional programming language"
  homepage "https://rud1-lang.org"
  version "0.2.0"
  license all_of: ["MIT", "CC-BY-4.0"]
  on_macos do
    on_arm do
      url "https://github.com/isolution-nl/rud1-lang.org/releases/download/v0.2.0/rud1-0.2.0-darwin-arm64.tar.gz"
      sha256 "ddb4a4247823f49cc7e68e096bda330e9e5cd6f94db26b54e9cadc49e33a3726"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/isolution-nl/rud1-lang.org/releases/download/v0.2.0/rud1-0.2.0-linux-arm64.tar.gz"
      sha256 "057388aa72a3ac4de6f99e0d2f9977132485d35a97c33514df5fc04022c30e13"
    end
    on_intel do
      url "https://github.com/isolution-nl/rud1-lang.org/releases/download/v0.2.0/rud1-0.2.0-linux-x86_64.tar.gz"
      sha256 "0275c2a5ece729df62573cb45dbf95a6707f88d6f28dec89759253569f3a3ce7"
    end
  end

  def install
    bin.install "bin/rud1"
    bin.install_symlink "rud1" => "trud1"
    (share/"rud1").install "share/rud1/lib"
    doc.install Dir["share/doc/rud1/*"]
  end

  test do
    assert_equal "2", shell_output("#{bin}/rud1 -e '1 + 1'")
    assert_equal "2", shell_output("#{bin}/trud1 -e '1 + 1'")
  end
end
