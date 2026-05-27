class Flint < Formula
  desc "P2P encrypted shell pipe — connect to a remote terminal from anywhere, no SSH server needed"
  homepage "https://github.com/KonstantinAxt/notes/tree/main/packages/flint"
  version "0.1.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/KonstantinAxt/notes/releases/download/v0.1.0/flint-aarch64-apple-darwin.tar.gz"
      sha256 "a1e73076f95236103f1c17607747119e6276cf8699a24b87d1bfc7ac80117c87"
    end
    on_intel do
      url "https://github.com/KonstantinAxt/notes/releases/download/v0.1.0/flint-x86_64-apple-darwin.tar.gz"
      sha256 "7bb08eafe38368e9dc31004b306d323fbda863bc07df205c5a4e24fd9eb7021d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/KonstantinAxt/notes/releases/download/v0.1.0/flint-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "028a16ce00a15e45a0f4a31e5b915c058c828175d93717efa544a49cf9d9d84d"
    end
    on_intel do
      url "https://github.com/KonstantinAxt/notes/releases/download/v0.1.0/flint-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "33d95929bbb9668b82f3597dc6209fdd7c45a5ce2f0df41b270cd3eacbe6274b"
    end
  end

  def install
    bin.install "flint"
  end

  test do
    assert_match "flint", shell_output("#{bin}/flint --version")
  end
end
