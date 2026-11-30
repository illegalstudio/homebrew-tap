class CodejournalCli < Formula
  desc "Project memory and work history for developers and coding agents"
  homepage "https://codejournal.online"
  version "0.1.2"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.2/codejournal-cli-v0.1.2-macos-arm64.tar.gz"
      sha256 "dc6267f7b03ae1eaa61947d884ec35ff5eb89d2d4c3fd66c779447159b0e47b8"
    end
    on_intel do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.2/codejournal-cli-v0.1.2-macos-x64.tar.gz"
      sha256 "5c68abb38c1b4fc23497a35a045cf095e8023cb941e9185a533f1be505d64d1d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.2/codejournal-cli-v0.1.2-linux-arm64.tar.gz"
      sha256 "d33ad21b3357ea9e4d9ec7ece78cd82c8ef0624d2d222f8695737d4a7a0b2486"
    end
    on_intel do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.2/codejournal-cli-v0.1.2-linux-x64.tar.gz"
      sha256 "77959165891ea238a25f9e1978a35e08d1d797382b4e15d603e7e546a12c67d5"
    end
  end
  def install
    bin.install "cj"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/cj --version")
  end
end
