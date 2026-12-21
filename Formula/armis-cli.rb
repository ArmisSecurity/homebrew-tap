class ArmisCli < Formula
  desc "Enterprise-grade CLI tool for static application security scanning"
  homepage "https://github.com/ArmisSecurity/armis-cli"
  version "1.30.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.30.0/armis-cli-darwin-amd64.tar.gz"
      sha256 "2a75ec989bdf6fe25f18bf838d47b5823bc56dc3f46291adbe5083489f542b42"
    end

    on_arm do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.30.0/armis-cli-darwin-arm64.tar.gz"
      sha256 "6e322531fd4e8071190027edbd6bcce84e2763e0f960401e1a0d65153e17a8a3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.30.0/armis-cli-linux-amd64.tar.gz"
      sha256 "4c126812135b6cf321272d18b8eb42de8ee90839a6f8e9f72509516129d1e588"
    end

    on_arm do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.30.0/armis-cli-linux-arm64.tar.gz"
      sha256 "6cf55b2ec28bbdbad370fe18a1873284222eb78890107f8a792432fd8d6a24d5"
    end
  end

  def install
    bin.install "armis-cli"
  end

  test do
    system bin/"armis-cli", "version"
  end
end
