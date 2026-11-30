class Laytrace < Formula
  desc "Visualize Pulumi previews and AWS CDK changes"
  homepage "https://github.com/maciejpvp/Laytrace"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.3/laytrace_0.1.3_darwin_arm64.tar.gz"
      sha256 "9df3386ad15cae2d5289503a06cba70ec06d2f5d11dfef644fa2ef031d5cd25e"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.3/laytrace_0.1.3_darwin_amd64.tar.gz"
      sha256 "1d70edaec6e5d85b8720661db31846d54fbae7e7c5e62df1d63617974638376d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.3/laytrace_0.1.3_linux_arm64.tar.gz"
      sha256 "82faecb09590551b66d61e05cd4dfb68b68398431927639c7b6f13b01fdaa3e0"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.3/laytrace_0.1.3_linux_amd64.tar.gz"
      sha256 "9dd03020770ad032b2053ffb360417e0b268554eee36f13d2fa36db285869b88"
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
