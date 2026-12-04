class Arachnid < Formula
  desc "ANANZI arachnid: local detection daemon and CLI (detection, not prevention)"
  homepage "https://github.com/ananzi-sec/arachnid"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ananzi-sec/arachnid/releases/download/arachnid-v0.1.0/arachnid-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "053e7a4deaa4442e510fe642f2ee06596604c293ba3046b10679ade1e7a18aab"
    end
    on_intel do
      url "https://github.com/ananzi-sec/arachnid/releases/download/arachnid-v0.1.0/arachnid-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "69f61868b482da394a3dab05706c4a7179e15edcc9a21adc6acb288931d1cc47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ananzi-sec/arachnid/releases/download/arachnid-v0.1.0/arachnid-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "94caace799c28f0bd1ce44b58c510a2e467607b682c60cba095fc9b4ea6eb186"
    end
    on_intel do
      url "https://github.com/ananzi-sec/arachnid/releases/download/arachnid-v0.1.0/arachnid-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "433bd6cc23b94a09155b0f11225d0e1cfa23ccc4f5336bc711586d90244ae919"
    end
  end

  def install
    bin.install "arachnid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arachnid --version")
  end
end
