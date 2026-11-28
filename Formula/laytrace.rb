class Laytrace < Formula
  desc "Visualize Pulumi previews and AWS CDK changes"
  homepage "https://github.com/maciejpvp/Laytrace"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.1/laytrace_0.1.1_darwin_arm64.tar.gz"
      sha256 "20ad233dd59fef2d2c48c139e485cf274b89e5e10b95b2e4e316131753f49a91"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.1/laytrace_0.1.1_darwin_amd64.tar.gz"
      sha256 "b6778ef5f78a3c7954369ae90516e9016bf2b097d3c855dcc135f8294c388151"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.1/laytrace_0.1.1_linux_arm64.tar.gz"
      sha256 "0f0d2db4da8e3521d507167d53792e289418f099f136ab5f0e792ac90ce75d6d"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.1/laytrace_0.1.1_linux_amd64.tar.gz"
      sha256 "7f7e8714cd501061c5ff8e056d0fe5a87c712a924f2c6bfaaec22e486ff851b3"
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
