class Laytrace < Formula
  desc "Visualize Pulumi previews and AWS CDK changes"
  homepage "https://github.com/maciejpvp/Laytrace"
  version "0.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.5/laytrace_0.2.5_darwin_arm64.tar.gz"
      sha256 "267d52493b145a7eafb2b9ce296862db5a69f0b99924982e03b0076fca1fdfb0"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.5/laytrace_0.2.5_darwin_amd64.tar.gz"
      sha256 "5641da9f3f517e828294d821ba00560cb0754ca2debd6642a1da384a25522ba4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.5/laytrace_0.2.5_linux_arm64.tar.gz"
      sha256 "f2d75ae8624886b732bc9ccaa13f332df421967d2265fcf851c01a5f580782e9"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.5/laytrace_0.2.5_linux_amd64.tar.gz"
      sha256 "acbd143ebfde82ddad09691b2220b60f9063b37937932bb387a964ebdf06937a"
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
