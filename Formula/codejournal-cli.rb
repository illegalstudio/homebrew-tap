class CodejournalCli < Formula
  desc "Project memory and work history for developers and coding agents"
  homepage "https://codejournal.online"
  version "0.1.6"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.6/codejournal-cli-v0.1.6-macos-arm64.tar.gz"
      sha256 "a3f777b4c97f1da2f2d94f238627db6382ab9bea604eab02080796f25b03dd07"
    end
    on_intel do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.6/codejournal-cli-v0.1.6-macos-x64.tar.gz"
      sha256 "618caaaa510f8af4c6d7173088de5092d932467e28e077efd97caeb0ba26962e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.6/codejournal-cli-v0.1.6-linux-arm64.tar.gz"
      sha256 "2d0f54c13955e1dd3c1cf0d769057c94ba4e847c27d72ea63fd5b4b4ea24a2eb"
    end
    on_intel do
      url "https://github.com/illegalstudio/codejournal-cli/releases/download/v0.1.6/codejournal-cli-v0.1.6-linux-x64.tar.gz"
      sha256 "ed3dba8f5089bbda6ca533242a15e64539210a157402d1426922ea3d0101ee44"
    end
  end
  def install
    bin.install "cj"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/cj --version")
  end
end
