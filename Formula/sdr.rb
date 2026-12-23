class Sdr < Formula
  desc "Offline-first Systems & Data Reference CLI and Charm TUI"
  homepage "https://sdr.staleco.com"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/staleco/sdr-cli/releases/download/v0.2.0/sdr_v0.2.0_darwin_arm64.tar.gz"
      sha256 "5aa1cc10a53c15b37ee9a5470f7658ab6381044251ce50063ae6a9769a407837"
    end

    on_intel do
      url "https://github.com/staleco/sdr-cli/releases/download/v0.2.0/sdr_v0.2.0_darwin_amd64.tar.gz"
      sha256 "d08ab766d0abdeb2ccd1ec6125dcfc0ebfebe9ac9189f35e3b3bf1a32f9a6b2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/staleco/sdr-cli/releases/download/v0.2.0/sdr_v0.2.0_linux_arm64.tar.gz"
      sha256 "27e4465f0a409e4060005c8fb6a537fe2505d7a8b1d586054b2bb3efd9ce2c6b"
    end

    on_intel do
      url "https://github.com/staleco/sdr-cli/releases/download/v0.2.0/sdr_v0.2.0_linux_amd64.tar.gz"
      sha256 "093317b7f008ff81f4f618deba3b3e5ad271505134e44ebf9c2fd0711506c9e9"
    end
  end

  def install
    bin.install "sdr"
  end

  test do
    assert_match "status=ok", shell_output("#{bin}/sdr health")
  end
end
