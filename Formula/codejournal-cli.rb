class CodejournalCli < Formula
  desc "Project memory and work history for developers and coding agents"
  homepage "https://codejournal.online"
  version "0.1.7"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.7/codejournal-cli-v0.1.7-macos-arm64.tar.gz"
      sha256 "7c5f218a4481d4ebc9f89633cbfe0a2b889fd4d2674f90baa23c35a7ea1a4298"
    end
    on_intel do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.7/codejournal-cli-v0.1.7-macos-x64.tar.gz"
      sha256 "d113c72ae0413085326bd52d180d69df82113357a4e16406f91550ec1cedcdfd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.7/codejournal-cli-v0.1.7-linux-arm64.tar.gz"
      sha256 "286a98942323c8c5b6a5ffea520bb88b5220a0ba1f95802371f866e714794d7a"
    end
    on_intel do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.7/codejournal-cli-v0.1.7-linux-x64.tar.gz"
      sha256 "6e3c7a5b4ec75f4ee52ba954d5155177b6fe7b346ec3d60b83af281337ce0279"
    end
  end
  def install
    bin.install "cj"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/cj --version")
  end
end
