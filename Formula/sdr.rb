class Sdr < Formula
  desc "Offline-first System Design Record (SDR) CLI and Charm TUI"
  homepage "https://sdr.staleco.com"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/staleco/sdr-cli/releases/download/v0.3.0/sdr_v0.3.0_darwin_arm64.tar.gz"
      sha256 "0d60e247003dc75ff4e73e8a5bbeb6f5c9d2a0cfb09433148f2bc267682119c3"
    end

    on_intel do
      url "https://github.com/staleco/sdr-cli/releases/download/v0.3.0/sdr_v0.3.0_darwin_amd64.tar.gz"
      sha256 "0afcf52c99650f4bee134b702b633ad6674942c86abb4d6d3ce18be63c8c8b8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/staleco/sdr-cli/releases/download/v0.3.0/sdr_v0.3.0_linux_arm64.tar.gz"
      sha256 "0b87a464b33097dcc59fd0144adfd0fe9bc819c25f273f3f57d95f21ea2aed98"
    end

    on_intel do
      url "https://github.com/staleco/sdr-cli/releases/download/v0.3.0/sdr_v0.3.0_linux_amd64.tar.gz"
      sha256 "7cef4be502c4c936ce84012d3557d72616da13dea6d486113a8c3205567c0c4b"
    end
  end

  def install
    bin.install "sdr"
  end

  test do
    assert_match "status=ok", shell_output("#{bin}/sdr health")
  end
end
