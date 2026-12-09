class Ggw < Formula
  desc "Git worktrees, ergonomic — store all worktrees of all your repos in a predictable location"
  homepage "https://github.com/illegalstudio/ggw"
  version "0.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/illegalstudio/ggw/releases/download/v0.3.5/ggw_0.3.5_darwin_arm64.zip"
      sha256 "20d6901478f0a59667249cd54813eee2344368cba218dd89074072873d5ce424"
    end
    on_intel do
      url "https://github.com/illegalstudio/ggw/releases/download/v0.3.5/ggw_0.3.5_darwin_amd64.zip"
      sha256 "3690812d6311ce10189dacd6eb1fdcac552a9fec6b6cac6745a0bd89905ae56e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/illegalstudio/ggw/releases/download/v0.3.5/ggw_0.3.5_linux_arm64.tar.gz"
      sha256 "f367bb0f19ff511e6db9c74c5c03c2d3ad4927bf42604bbebc1efdaac7571bac"
    end
    on_intel do
      url "https://github.com/illegalstudio/ggw/releases/download/v0.3.5/ggw_0.3.5_linux_amd64.tar.gz"
      sha256 "4eedd899152512072dbf777ab11f4abac897ae049d6572ecf999ec20cbbd283f"
    end
  end

  def install
    bin.install "ggw"
  end

  def caveats
    <<~EOS
      Install the bundled GGW skill for AI agents with:
        ggw skills install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ggw --version")
    assert_match "skills", shell_output("#{bin}/ggw --help")
  end
end
