class Flint < Formula
  desc "P2P encrypted shell pipe — connect to a remote terminal from anywhere, no SSH server needed"
  homepage "https://github.com/KonstantinAxt/flint"
  version "0.1.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/KonstantinAxt/flint/releases/download/v0.1.0/flint-aarch64-apple-darwin.tar.gz"
      sha256 "e7e1a3f0a82a2f488d3e9bd53c164d907e347a076cd9b7dc9402f74403c11e87"
    end
    on_intel do
      url "https://github.com/KonstantinAxt/flint/releases/download/v0.1.0/flint-x86_64-apple-darwin.tar.gz"
      sha256 "40359ed0c4bbf78488bfcda3e23268dbe220c418723829b5f1fa26a145a8a0d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/KonstantinAxt/flint/releases/download/v0.1.0/flint-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "302b422aa75b8118b804646f241aee8fc678ef23c7b8569636ab3e04bdf8a0c7"
    end
    on_intel do
      url "https://github.com/KonstantinAxt/flint/releases/download/v0.1.0/flint-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac336415ef03f1d9325778a4a74d9a211fa727b8a1d2185d9cc6ad20237d0c41"
    end
  end

  def install
    bin.install "flint"
  end

  test do
    assert_match "flint", shell_output("#{bin}/flint --version")
  end
end
