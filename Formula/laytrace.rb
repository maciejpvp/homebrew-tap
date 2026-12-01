class Laytrace < Formula
  desc "Visualize Pulumi previews and AWS CDK changes"
  homepage "https://github.com/maciejpvp/Laytrace"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.0/laytrace_0.2.0_darwin_arm64.tar.gz"
      sha256 "46afa74f0aa0e04a24f9af5c02ce01057aece93a9e65a319e5937046e1ce4bba"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.0/laytrace_0.2.0_darwin_amd64.tar.gz"
      sha256 "4496beb0a3e694cd860229f57ab08ea35d69d9e51bbf00e3469ecfc82b44b73e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.0/laytrace_0.2.0_linux_arm64.tar.gz"
      sha256 "f5c9d3314fea02523d2fb43b2638b2948b36ec038a3e80cd0d75229a71da7a93"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.0/laytrace_0.2.0_linux_amd64.tar.gz"
      sha256 "275cb3de1b87fd7a3c33abbb9a9e626b5fb0f870aba45dd7f1806b90ac7ee5da"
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
