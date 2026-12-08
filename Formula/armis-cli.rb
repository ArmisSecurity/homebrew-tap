class ArmisCli < Formula
  desc "Enterprise-grade CLI tool for static application security scanning"
  homepage "https://github.com/ArmisSecurity/armis-cli"
  version "1.29.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.29.0/armis-cli-darwin-amd64.tar.gz"
      sha256 "a9bb65ee81da1b3cd470529c01362c169865616d9a9b223685aa0d44f2dc8247"
    end

    on_arm do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.29.0/armis-cli-darwin-arm64.tar.gz"
      sha256 "001c43aa52b0d3dd73dbcacbc38fe8889885b83bbed918b5ec96e85b9c340744"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.29.0/armis-cli-linux-amd64.tar.gz"
      sha256 "0308eea194650f5df8de3a53d1b1a0ca5397a7a362724c40db95c35bc20ff6f0"
    end

    on_arm do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.29.0/armis-cli-linux-arm64.tar.gz"
      sha256 "3a2779f4d940f0e9a6bb659f64097a347cdeb39173ccaad276441b1081ad2dcd"
    end
  end

  def install
    bin.install "armis-cli"
  end

  test do
    system bin/"armis-cli", "version"
  end
end
