# frozen_string_literal: true

# tgrep uses the system POSIX regex library and ships a native archive for each platform.
class Tgrep < Formula
  desc "Search documentation and compare translations side by side"
  homepage "https://github.com/antfrog/tgrep"
  version "0.1.3"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-darwin-arm64.tar.gz"
      sha256 "3ae1ee8393cf7b6a78962a5c986f4e61ad8897a51bec75057ada24957b9961fc"
    end
    on_intel do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-darwin-amd64.tar.gz"
      sha256 "51cb598863bf02d5b18a2411481743a8b87775ee2ed610e14c2927c8e14772b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-linux-arm64.tar.gz"
      sha256 "91efe63b02da052a154f5fa7e753195be9928c8d37634a8a862bbf24273f0c02"
    end
    on_intel do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-linux-amd64.tar.gz"
      sha256 "75e3f7721926f46547d4b0f8c17529501f116931479518af79bd365deede1059"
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
