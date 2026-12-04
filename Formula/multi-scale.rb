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

  post_install_steps do
    run "/usr/bin/open", args: ["{{opt_prefix}}/libexec/multi-scale.app"], must_succeed: false
  end

  def caveats
    <<~EOS
      multi-scale was opened from Homebrew's stable opt path:
        #{opt_prefix}/libexec/multi-scale.app

      Grant Accessibility and Screen Recording when it asks. Before later
      upgrades, quit the running agent first so its windows are restored:
        multi-scale quit
    EOS
  end

  test do
    assert_match "multi-scale", shell_output("#{bin}/multi-scale --help")
  end
end
