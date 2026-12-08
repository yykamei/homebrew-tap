class Thwack < Formula
  desc "Command-line file finder inspired by GitHub's Go to file"
  homepage "https://github.com/yykamei/thwack"
  url "https://github.com/yykamei/thwack/releases/download/v0.13.1/thwack-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "f7156cda59e893fb0796850198eeff0cd7a485c8a6ae6436af17abf8b62b3511"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/yykamei/thwack/releases/download/v0.13.1/thwack-aarch64-apple-darwin.tar.gz"
      sha256 "8c336fb2d54770b97b0e9e86a2ac5d4762bb2011691628f344e463e9374c62cc"
    end

    on_intel do
      url "https://github.com/yykamei/thwack/releases/download/v0.13.1/thwack-x86_64-apple-darwin.tar.gz"
      sha256 "efd40d38819d2f31662e89f0fc5ca133dde1382605c86a160d361362a3c75185"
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
