# typed: false
# frozen_string_literal: true

# Homebrew Formula for Yamlr
# Install via: brew install yamlr/tap/yamlr
class Yamlr < Formula
  desc "Reconcile and repair Kubernetes configurations before deployment"
  homepage "https://yamlr.dev"
  version "0.1.3"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yamlr/releases/releases/download/v#{version}/yamlr-macos-aarch64.tar.gz"
      sha256 "8d8d29293926e2e0861b0e6e9497d0059ea8a00fb437dd4f5577611b96a9745b"
    else
      url "https://github.com/yamlr/releases/releases/download/v#{version}/yamlr-macos-x86_64.tar.gz"
      sha256 "78e27ba85dd3c55b842d2083f6d760297c0f3d2a7a7f0c40a805139215c168e9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yamlr/releases/releases/download/v#{version}/yamlr-linux-aarch64.tar.gz"
      sha256 "c879bcf2c989c78e52c4095d28623d99134e9c531840c3d0b18e865d8378d575"
    else
      url "https://github.com/yamlr/releases/releases/download/v#{version}/yamlr-linux-x86_64.tar.gz"
      sha256 "87cdd07b991ebde72070615535a0f208a7414989fd538943f4d0f6631b8e5744"
    end
  end

  def install
    bin.install "yamlr"
  end

  test do
    assert_match "Configuration Resolution Plane", shell_output("#{bin}/yamlr --help")
  end
end
