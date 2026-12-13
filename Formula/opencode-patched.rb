class OpencodePatched < Formula
  desc "AI coding agent for the terminal"
  homepage "https://github.com/egigoka/opencode"
  version "2.5.1"
  license "MIT"

  depends_on "ripgrep"

  on_macos do
    on_arm do
      url "https://github.com/egigoka/opencode/releases/download/v2.5.1/opencode-darwin-arm64.zip"
      sha256 "8821264572d4d5e844b2ea7bb3d009b31edeb7dcf92be8e6872862b8482a76d2"
    end
    on_intel do
      url "https://github.com/egigoka/opencode/releases/download/v2.5.1/opencode-darwin-x64.zip"
      sha256 "72480fc6e5f9e0497ad373a5b6026cc48f81d0a950ea5f5f648fd724258415c5"
    end
  end

  on_linux do
    on_arm do
      if File.exist?("/etc/alpine-release")
        url "https://github.com/egigoka/opencode/releases/download/v2.5.1/opencode-linux-arm64-musl.tar.gz"
        sha256 "1bed06bc7f2b1b9794b83c7942c2952a2cbe25381132906b87b4c33f05561b89"
      else
        url "https://github.com/egigoka/opencode/releases/download/v2.5.1/opencode-linux-arm64.tar.gz"
        sha256 "87801848a314eae74870f35ebaf39444903a50699b144f06ca64e57b53691901"
      end
    end
    on_intel do
      if File.exist?("/etc/alpine-release")
        url "https://github.com/egigoka/opencode/releases/download/v2.5.1/opencode-linux-x64-musl.tar.gz"
        sha256 "423ec736f467c2d7e45680016c96d1762be27947cb394e2206cb5a2bc2b5bf0c"
      else
        url "https://github.com/egigoka/opencode/releases/download/v2.5.1/opencode-linux-x64.tar.gz"
        sha256 "3748cc3a79a14bdb43bde2c34e7f2692a97816aa7e980279332b7a377864dd05"
      end
    end
  end

  conflicts_with "opencode", because: "both install an `opencode` binary"

  def install
    bin.install "opencode"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opencode --version")
  end
end
