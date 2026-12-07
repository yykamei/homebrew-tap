class Thwack < Formula
  desc "Command-line file finder inspired by GitHub's Go to file"
  homepage "https://github.com/yykamei/thwack"
  url "https://github.com/yykamei/thwack/releases/download/v0.13.0/thwack-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "e9623bdcbc67ccee29486205ad9a97e2d5f88095de473d9caa5cfa8a67b0ff81"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/yykamei/thwack/releases/download/v0.13.0/thwack-aarch64-apple-darwin.tar.gz"
      sha256 "019fc24b5962e540177cf12f2fe21b5c8ae6b43f3d105e33838ecd2166b2b61b"
    end

    on_intel do
      url "https://github.com/yykamei/thwack/releases/download/v0.13.0/thwack-x86_64-apple-darwin.tar.gz"
      sha256 "06ccfe1f2aeaa69b424074e69e34e4dd793f79c0bfa646eadba30ccec8411f69"
    end
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    bin.install "thwack"
  end

  test do
    (testpath/"hello.txt").write "hello\n"
    assert_equal "hello.txt\n", shell_output("#{bin}/thwack --print hello")
  end
end
