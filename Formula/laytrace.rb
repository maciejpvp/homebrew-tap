class Laytrace < Formula
  desc "Visualize Pulumi previews and AWS CDK changes"
  homepage "https://github.com/maciejpvp/Laytrace"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.2/laytrace_0.2.2_darwin_arm64.tar.gz"
      sha256 "833cff157446c5c174aef57ca29a94fe1787e3e99c99849796a0e17de55ba175"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.2/laytrace_0.2.2_darwin_amd64.tar.gz"
      sha256 "0f6765ae781afe8639d96c27cf15dab04d49b9e66ca5ae9f029294bc3eb03a1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.2/laytrace_0.2.2_linux_arm64.tar.gz"
      sha256 "c4567b2abbc6a624ec3e64f64ca8fa460a225a97d0ec484cf51627acb13306f1"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.2/laytrace_0.2.2_linux_amd64.tar.gz"
      sha256 "77385b6062fec6baf6f5052d161b225482e124407e97fd2ab492c6e7650dbc75"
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
