# frozen_string_literal: true

# tgrep uses the system POSIX regex library and ships a native archive for each platform.
class Tgrep < Formula
  desc "Search documentation and compare translations side by side"
  homepage "https://github.com/antfrog/tgrep"
  version "0.1.1"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-darwin-arm64.tar.gz"
      sha256 "128923d1a23ab2228e53407d9df0d916c6f5342d3500bf12f651c7d2d7c7f83e"
    end
    on_intel do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-darwin-amd64.tar.gz"
      sha256 "d59dec6ba6f3de34b0a9f668662f419e5ff162990dd28f58e60b44bff40fee43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-linux-arm64.tar.gz"
      sha256 "6ca75219ee0ddfd2f071e5eeb36cf3bda620316410a0cd5f41cdd30b27cb1187"
    end
    on_intel do
      url "https://github.com/antfrog/tgrep/releases/download/v#{version}/tgrep-linux-amd64.tar.gz"
      sha256 "0ba3f6fc87ee98e6ad18211a24bc74677152683422536e8ea291e057b186e5d1"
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
