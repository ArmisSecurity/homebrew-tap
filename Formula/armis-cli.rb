class ArmisCli < Formula
  desc "Enterprise-grade CLI tool for static application security scanning"
  homepage "https://github.com/ArmisSecurity/armis-cli"
  version "1.28.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.28.0/armis-cli-darwin-amd64.tar.gz"
      sha256 "6ba942f63153c6bca4e96625e458d55afac907fcedf90ebba465c2148ddcf41d"
    end

    on_arm do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.28.0/armis-cli-darwin-arm64.tar.gz"
      sha256 "f8a4fb4259ba22604481edb44caaaf9a8ac70c3356ceb15ac84f958bb731be6a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.28.0/armis-cli-linux-amd64.tar.gz"
      sha256 "a7c1b962295020399a59bda056b61037b875a852baa33ac2517ea65b0116350e"
    end

    on_arm do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.28.0/armis-cli-linux-arm64.tar.gz"
      sha256 "18300ed7f4af9af4109c997e5ce9a1fac9d2e5c8abc7d855ef5b387b910f6f90"
    end
  end

  def install
    bin.install "armis-cli"
  end

  test do
    system bin/"armis-cli", "version"
  end
end
