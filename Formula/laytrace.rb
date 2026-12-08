class Laytrace < Formula
  desc "Visualize Pulumi previews and AWS CDK changes"
  homepage "https://github.com/maciejpvp/Laytrace"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.4/laytrace_0.2.4_darwin_arm64.tar.gz"
      sha256 "083debe9ff0ec7925fd6da7b8b32ca7570371f980b07f96426b7e65bbdd44fae"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.4/laytrace_0.2.4_darwin_amd64.tar.gz"
      sha256 "71f916049efb3e59632c498b04cc0febc3eff75d09661c87d8b4feaf2ade9534"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.4/laytrace_0.2.4_linux_arm64.tar.gz"
      sha256 "ed7a8e5630a7e511be22a2bb5e3785061ec688d912af495337dc500ad79089b8"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.4/laytrace_0.2.4_linux_amd64.tar.gz"
      sha256 "c812b67f9a1e021622d2c23991a13990022c655fcaf0f984c6397bf07ebd4215"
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
