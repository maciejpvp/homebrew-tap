class Laytrace < Formula
  desc "Visualize Pulumi previews and AWS CDK changes"
  homepage "https://github.com/maciejpvp/Laytrace"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.6/laytrace_0.1.6_darwin_arm64.tar.gz"
      sha256 "f93c6027f3dab302f727f80e1d15f2f2da39897f7d04edf06e44f8d337f75205"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.6/laytrace_0.1.6_darwin_amd64.tar.gz"
      sha256 "3d15cc98110ee7db88b952998a331626295cc980b5bde49b565e8ceb3c68d991"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.6/laytrace_0.1.6_linux_arm64.tar.gz"
      sha256 "da4564c4a3ad2217a60c237f8f9ff80cd9ead763d54312cb254d8d4b8a6e4346"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.6/laytrace_0.1.6_linux_amd64.tar.gz"
      sha256 "25f7542fd610f8f844016b586d67a3ed0a3c1f450ac524dabb125cbeec972a41"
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
