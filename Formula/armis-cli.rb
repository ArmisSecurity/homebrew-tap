class ArmisCli < Formula
  desc "Enterprise-grade CLI tool for static application security scanning"
  homepage "https://github.com/ArmisSecurity/armis-cli"
  version "1.27.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.27.0/armis-cli-darwin-amd64.tar.gz"
      sha256 "6f683fd3128befb986b4a00715e1e1c1c0c9a565ade685ee548abb17dc08ff7b"
    end

    on_arm do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.27.0/armis-cli-darwin-arm64.tar.gz"
      sha256 "93b4dd68e0a82038459d3f3848b3d039b228d27d6fa99bfd7153c02db0b1dffd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.27.0/armis-cli-linux-amd64.tar.gz"
      sha256 "437563091ea368aac8f03fdad9a5c436df5fc54dcb6ac4915d3d2bf9ddd2e695"
    end

    on_arm do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.27.0/armis-cli-linux-arm64.tar.gz"
      sha256 "779de5eb1b5f25c5b3609aa73ea78e979059981e7fa173e4d8a6b314374ea5b4"
    end
  end

  def install
    bin.install "armis-cli"
  end

  test do
    system bin/"armis-cli", "version"
  end
end
