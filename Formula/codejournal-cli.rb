class CodejournalCli < Formula
  desc "Project memory and work history for developers and coding agents"
  homepage "https://codejournal.online"
  version "0.1.3"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.3/codejournal-cli-v0.1.3-macos-arm64.tar.gz"
      sha256 "18c6caf4deb947d659aca3cb81be9d2e0a27166d2b080f8ef7a7c6154fdc5cbf"
    end
    on_intel do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.3/codejournal-cli-v0.1.3-macos-x64.tar.gz"
      sha256 "b76c5b95797d1c60af737d39e5c98dfdd3297f6ebf57bfa59fe651a622571715"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.3/codejournal-cli-v0.1.3-linux-arm64.tar.gz"
      sha256 "bffccd5d8b96a9d982f5c61a8d532cb192990e05e6e9a782482793d1b257f091"
    end
    on_intel do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.3/codejournal-cli-v0.1.3-linux-x64.tar.gz"
      sha256 "f2fa20278b5a61b183d3d6baeda18c0bf61a8334d3f255bb96bc1fe64ae87821"
    end
  end
  def install
    bin.install "cj"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/cj --version")
  end
end
