class Sigil < Formula
  desc "Automated security auditing for AI agent code"
  homepage "https://sigilsec.ai"
  license "Apache-2.0"
  version "1.3.8"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/NOMARK-PUBLIC/sigil/releases/download/v1.3.8/sigil-macos-arm64.tar.gz"
      sha256 "d0dd423634c42c0b1a83e47f9f327ce3bdde7e1493cac5e4e19b851304656f61"
    else
      url "https://github.com/NOMARK-PUBLIC/sigil/releases/download/v1.3.8/sigil-macos-x64.tar.gz"
      sha256 "73c97b85976e4d6e3d4aaa6a4096560a345cafff8da43a7b33055ea90f3376f6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/NOMARK-PUBLIC/sigil/releases/download/v1.3.8/sigil-linux-arm64.tar.gz"
      sha256 "801df0d873d405079372d4c0ec2f2dbc0391693c77cee3c9cf2b37a7dc70babf"
    else
      url "https://github.com/NOMARK-PUBLIC/sigil/releases/download/v1.3.8/sigil-linux-x64.tar.gz"
      sha256 "124f54b5ccee1f04c44b9c3ecfad348cae08113db0ea543642975a2ca2394474"
    end
  end

  def install
    bin.install "sigil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sigil --version")
    (testpath/"test.py").write("print('hello')")
    system "#{bin}/sigil", "scan", testpath/"test.py"
  end
end
