class MultiScale < Formula
  desc "Per-app zoom for native Mac apps"
  homepage "https://github.com/laststance/multi-scale"
  url "https://github.com/laststance/multi-scale/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "53de7ffefe6a444c5ffbaeeb05c02cf3ff1d93bd5fa05679dd1496af605c9128"
  license "MIT"

  depends_on macos: :sonoma
  uses_from_macos "swift" => :build

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    system "scripts/bundle.sh"

    libexec.install "build/multi-scale.app"
    bin.install_symlink libexec/"multi-scale.app/Contents/MacOS/multi-scale"
  end

  def post_install
    target = Pathname.new(Dir.home)/"Applications/multi-scale.app"
    staged = target.parent/".multi-scale.app.installing"
    replaced = target.parent/".multi-scale.app.replaced"

    if target.exist?
      system libexec/"multi-scale.app/Contents/MacOS/multi-scale", "quit", out: File::NULL, err: File::NULL
      system libexec/"multi-scale.app/Contents/MacOS/multi-scale", "restore", out: File::NULL, err: File::NULL
    end

    target.parent.mkpath
    rm_rf staged
    rm_rf replaced
    system "ditto", libexec/"multi-scale.app", staged
    mv target, replaced if target.exist?
    mv staged, target
    rm_rf replaced
    system "open", target
  end

  def caveats
    <<~EOS
      multi-scale was copied to ~/Applications/multi-scale.app and opened.
      Grant Accessibility and Screen Recording when it asks.

      For permission grants to survive later source rebuilds, create the local
      signing identity once before reinstalling:
        curl -fsSL https://raw.githubusercontent.com/laststance/multi-scale/v0.1.0/scripts/signing-identity.sh | bash
    EOS
  end

  test do
    assert_match "multi-scale", shell_output("#{bin}/multi-scale --help")
  end
end
