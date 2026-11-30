# frozen_string_literal: true

# tgrep uses the system POSIX regex library and ships a native archive for each platform.
class Tgrep < Formula
  desc "Search documentation and compare translations side by side"
  homepage "https://github.com/antfrog/tgrep"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-darwin-arm64.tar.gz"
      sha256 "9af35f197da1cdc48ed75fff6381d135579f0eaa22f96ed81fd96ed7579f3808"
    end
    on_intel do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-darwin-amd64.tar.gz"
      sha256 "7f2dffae68dbf2202fff69834a8289d92e0578428d38319c4b97f48e1fa6f973"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-linux-arm64.tar.gz"
      sha256 "e3ca9f698e99d6a155d22141c0786b22d25befc6428c8a6d53faaf09eb61b501"
    end
    on_intel do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-linux-amd64.tar.gz"
      sha256 "94cbd85e359ee920a4366d81c55bc43a3acdf9e7ca2dbaa197fd2925385edd3c"
    end
  end

  def install
    bin.install "tgrep"
    pkgshare.install "licenses"
  end

  test do
    (testpath/"en/guide.md").write("Sign in\n")
    (testpath/"ko/guide.md").write("로그인\n")
    ENV["TGREP_ENTER_ACTION"] = "print"
    ENV["FZF_DEFAULT_OPTS"] = "--filter=guide"
    assert_equal "./en/guide.md:1:Sign in", shell_output("#{bin}/tgrep 'sign in'").chomp
  end
end
