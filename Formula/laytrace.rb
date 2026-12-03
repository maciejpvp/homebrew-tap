class Laytrace < Formula
  desc "Visualize Pulumi previews and AWS CDK changes"
  homepage "https://github.com/maciejpvp/Laytrace"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.1/laytrace_0.2.1_darwin_arm64.tar.gz"
      sha256 "0bde27b5adc247e1c4d1264a4914d3a0b725fca472c5abcaefc8c64bb61bc863"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.1/laytrace_0.2.1_darwin_amd64.tar.gz"
      sha256 "d60c6478a5c7e7717026950c41c4625c040518627d41666ef3dadf9e15ced3ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.1/laytrace_0.2.1_linux_arm64.tar.gz"
      sha256 "e9cadb4d0174f54e440448fc8c6fc544a2fccf36f1b49dff1de8accb2e3ac88e"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.1/laytrace_0.2.1_linux_amd64.tar.gz"
      sha256 "b6bb8cd71faf5ff8eea3644b61720ff92e5e1e36222b1dd2e52cbf7edaa023df"
    end
  end

  def install
    bin.install "laytrace"
    pkgshare.install "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/laytrace --version")
  end
end
