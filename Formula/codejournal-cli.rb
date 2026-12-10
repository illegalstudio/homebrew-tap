class CodejournalCli < Formula
  desc "Project memory and work history for developers and coding agents"
  homepage "https://codejournal.online"
  version "0.1.5"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.5/codejournal-cli-v0.1.5-macos-arm64.tar.gz"
      sha256 "4b1428274cbc35e5ef42a1924c51b099bf377072dff118bfdbb394a3c4a6540d"
    end
    on_intel do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.5/codejournal-cli-v0.1.5-macos-x64.tar.gz"
      sha256 "b695ddcf9765e4482deb3d0bb061ec4919dc111dd9bcdafb4f8837523fb749ae"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.5/codejournal-cli-v0.1.5-linux-arm64.tar.gz"
      sha256 "ab85a3352793fa2ad2d34b65d25f268e5cee4e0d2a6e51ef33b2722d28982e04"
    end
    on_intel do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.5/codejournal-cli-v0.1.5-linux-x64.tar.gz"
      sha256 "6132b4e541972124daf4d72aa3640e5bbc7f5e6a10af5a3a9f7228e6be30244a"
    end
  end
  def install
    bin.install "cj"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/cj --version")
  end
end
