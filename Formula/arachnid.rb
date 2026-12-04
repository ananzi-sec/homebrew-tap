class Arachnid < Formula
  desc "ANANZI arachnid: local detection daemon and CLI (detection, not prevention)"
  homepage "https://github.com/ananzi-sec/arachnid"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ananzi-sec/arachnid/releases/download/arachnid-v0.2.0/arachnid-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "cd8d223aeaaec29bea0bfbd062546dbbb0a270fe54e7ead411bcdc039dc49d1a"
    end
    on_intel do
      url "https://github.com/ananzi-sec/arachnid/releases/download/arachnid-v0.2.0/arachnid-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "2a755a963ca60b96ccb82086c7065aae781103250d3ff11ff9843abd79a5cb95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ananzi-sec/arachnid/releases/download/arachnid-v0.2.0/arachnid-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "44d903f6b63189dcb92d6b6233fb56903a016e9b86d367f7e5297b5f0c28ec25"
    end
    on_intel do
      url "https://github.com/ananzi-sec/arachnid/releases/download/arachnid-v0.2.0/arachnid-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "54ab72225f9c3f15034830dfc4311533d3dd7b6bfed9177a503efa70c6987b2e"
    end
  end

  def install
    bin.install "arachnid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arachnid --version")
  end
end
