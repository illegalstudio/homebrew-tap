class CodejournalCli < Formula
  desc "Project memory and work history for developers and coding agents"
  homepage "https://codejournal.online"
  version "0.1.8"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.8/codejournal-cli-v0.1.8-macos-arm64.tar.gz"
      sha256 "229c20e54297e96bb48b8f3d54bb7014dfcf973c321d9bcfebd21f56eab0ac08"
    end
    on_intel do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.8/codejournal-cli-v0.1.8-macos-x64.tar.gz"
      sha256 "c33c6ea5b7a765bc28d6cd63c934e30ae3364c220335aaed1cfa59790941708f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.8/codejournal-cli-v0.1.8-linux-arm64.tar.gz"
      sha256 "a7db983db85437be6fdb265bca61b4c803ed2412e7adb3a3d9f50537db6231d2"
    end
    on_intel do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.8/codejournal-cli-v0.1.8-linux-x64.tar.gz"
      sha256 "57c7da61e69a3ddc006ad6c09d1726e1a02dd516960534be418255029beb2239"
    end
  end
  def install
    bin.install "cj"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/cj --version")
  end
end
