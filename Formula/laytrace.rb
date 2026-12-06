class Laytrace < Formula
  desc "Visualize Pulumi previews and AWS CDK changes"
  homepage "https://github.com/maciejpvp/Laytrace"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.3/laytrace_0.2.3_darwin_arm64.tar.gz"
      sha256 "4e29abf79cb297b6660771ed5987a621bebfbd0033fc843ce946adbfceeacc3d"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.3/laytrace_0.2.3_darwin_amd64.tar.gz"
      sha256 "00b5b22283f028f44d3890da553494bb95591fad915d63bcc1b15b525c3019b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.3/laytrace_0.2.3_linux_arm64.tar.gz"
      sha256 "152ab2eab68b40584bf3b98f5675e1a7de8778152a67bba241802b660f73255c"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.2.3/laytrace_0.2.3_linux_amd64.tar.gz"
      sha256 "f58126d1d709e1b4aabaccfc55b78778d8bf4948d5f67735e7b499848a8eb3c8"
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
