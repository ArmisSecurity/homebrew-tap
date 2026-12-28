class ArmisCli < Formula
  desc "Enterprise-grade CLI tool for static application security scanning"
  homepage "https://github.com/ArmisSecurity/armis-cli"
  version "1.31.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.31.0/armis-cli-darwin-amd64.tar.gz"
      sha256 "9592a37dfbbaf3e554d80686c954617eab07611a6064cbcf026101465d0e6dbe"
    end

    on_arm do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.31.0/armis-cli-darwin-arm64.tar.gz"
      sha256 "b5eb6575e8b3674f772c75a22557b7bc2812d6c6dbcb69b12d71c57838b16288"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.31.0/armis-cli-linux-amd64.tar.gz"
      sha256 "2ddf1a2bfba37ba956834b6aa8f29643ebe86dce4e755b8de0e7ebb195815c1c"
    end

    on_arm do
      url "https://github.com/ArmisSecurity/armis-cli/releases/download/v1.31.0/armis-cli-linux-arm64.tar.gz"
      sha256 "686248be9e8134129f18a3721b298a4a769e6bec6a6dd082c2404d17c46679fa"
    end
  end

  def install
    bin.install "armis-cli"

    # Shell completions (available from v1.0.8+)
    bash_completion.install "completions/armis-cli.bash" => "armis-cli" if File.exist?("completions/armis-cli.bash")
    zsh_completion.install "completions/_armis-cli" if File.exist?("completions/_armis-cli")
    fish_completion.install "completions/armis-cli.fish" if File.exist?("completions/armis-cli.fish")
  end

  test do
    system bin/"armis-cli", "version"
  end
end
