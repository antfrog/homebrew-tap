# frozen_string_literal: true

# tgrep uses the system POSIX regex library and ships a native archive for each platform.
class Tgrep < Formula
  desc "Search documentation and compare translations side by side"
  homepage "https://github.com/antfrog/tgrep"
  version "0.1.2"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-darwin-arm64.tar.gz"
      sha256 "bc0ae38dc4b8103ac9a932b5bd10607e2a927e1f95519723eadd2920e3e88427"
    end
    on_intel do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-darwin-amd64.tar.gz"
      sha256 "d0410c3f4c21e64921ef39d2afe3304b502fc6568356cbbcb7ca6dbb912b506b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-linux-arm64.tar.gz"
      sha256 "19126797e0809de879fc588ba2e15d8e1d0bfb5cd78d71dc870198169a27fb02"
    end
    on_intel do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-linux-amd64.tar.gz"
      sha256 "7cfd506e3b9201a8d194559bd494aefdc297ed78fa263af69da82288245e23d2"
    end
  end

  def install
    bin.install "tgrep"
    pkgshare.install "licenses"
  end

  test do
    (testpath/"en/guide.md").write("Sign in\n")
    (testpath/"ko/guide.md").write("로그인\n")
    ENV["TGREP_TARGET_LANGS"] = "ko"
    ENV["TGREP_ENTER_ACTION"] = "print"
    ENV["FZF_DEFAULT_OPTS"] = "--filter=guide"
    assert_equal "./en/guide.md:1:Sign in", shell_output("#{bin}/tgrep 'sign in'").chomp
  end
end
