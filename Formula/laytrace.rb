class Laytrace < Formula
  desc "Visualize Pulumi previews and AWS CDK changes"
  homepage "https://github.com/maciejpvp/Laytrace"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.5/laytrace_0.1.5_darwin_arm64.tar.gz"
      sha256 "04094c68a81e9cc07f29c438205ecaea3e6b6433f6a3362a14f79494d7f3eda6"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.5/laytrace_0.1.5_darwin_amd64.tar.gz"
      sha256 "05afb112d790dea4408c636d6419fe386b7bffb8a20c50e5c8c1583dff96034f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.5/laytrace_0.1.5_linux_arm64.tar.gz"
      sha256 "c9593f99da81aba4131a2b70f0bb5d34b58d30303e41b88556a0ea4089cb5097"
    end
    on_intel do
      url "https://github.com/maciejpvp/Laytrace/releases/download/v0.1.5/laytrace_0.1.5_linux_amd64.tar.gz"
      sha256 "adb98901ff3cf08471916e2993a84533e8e90d2e50a9f19c623e25f5346db86b"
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
