class Laytrace < Formula
  desc "Visualize Pulumi previews and AWS CDK changes"
  homepage "https://github.com/maciejpvp/Laytrace"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.2/laytrace_0.1.2_darwin_arm64.tar.gz"
      sha256 "004c8dfb714b38c061def41e8834ae2e27eda53ddfb1e6494525eaebdea05d73"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.2/laytrace_0.1.2_darwin_amd64.tar.gz"
      sha256 "b030655f83257cb9b3a19055772e2bad937ed112b5ec3f43592ea0a183f3feff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.2/laytrace_0.1.2_linux_arm64.tar.gz"
      sha256 "2f4d65444814495620aa715e0c77159fda1daff9cd50978234685bc65b5a0cb5"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.2/laytrace_0.1.2_linux_amd64.tar.gz"
      sha256 "8ec423b51e8b7b34c6e0a90d68f7b4fd3e6c85bf51e36e38e15c19514f7c1373"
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
