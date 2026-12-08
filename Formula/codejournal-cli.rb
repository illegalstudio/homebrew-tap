class CodejournalCli < Formula
  desc "Project memory and work history for developers and coding agents"
  homepage "https://codejournal.online"
  version "0.1.4"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.4/codejournal-cli-v0.1.4-macos-arm64.tar.gz"
      sha256 "75cefaf4dd61b39ba7f6f210dc3f84467254c3fd441bb322619aa4573ac66470"
    end
    on_intel do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.4/codejournal-cli-v0.1.4-macos-x64.tar.gz"
      sha256 "4ac835482a3d17b8e4477fe3b90d07e84724d3f54bb5c27eb4ba99301e03c3e3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.4/codejournal-cli-v0.1.4-linux-arm64.tar.gz"
      sha256 "0a3b501039a70d4144cbc3a43c8fbe28eaafae42d09fa79b4b06680720f954fe"
    end
    on_intel do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.4/codejournal-cli-v0.1.4-linux-x64.tar.gz"
      sha256 "655cd6b41b81e8710f11b17c2ab6ea0e573136628acb461511039da5b555fad9"
    end
  end
  def install
    bin.install "cj"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/cj --version")
  end
end
