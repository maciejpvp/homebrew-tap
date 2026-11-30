class Laytrace < Formula
  desc "Visualize Pulumi previews and AWS CDK changes"
  homepage "https://github.com/maciejpvp/Laytrace"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.4/laytrace_0.1.4_darwin_arm64.tar.gz"
      sha256 "8527929eaa8b92728d8ef0d35e24e72d35faedad52075d615a74340f15925c87"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.4/laytrace_0.1.4_darwin_amd64.tar.gz"
      sha256 "c344874ed1cb1300a02163b67d87e68fa08576758520b85c7a7d45c090523327"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.4/laytrace_0.1.4_linux_arm64.tar.gz"
      sha256 "10067008a13d3624b3f2d54b1504c36c4436932f66870d4c414f56c76d1319a9"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.4/laytrace_0.1.4_linux_amd64.tar.gz"
      sha256 "9b51dde3230e5d117f4a0c581e168de28ec06d95223d622aeea139989092807b"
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
