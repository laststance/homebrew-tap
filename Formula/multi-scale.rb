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
    libexec.install "scripts/restore-through-installed.sh"
    (libexec/"install-user-app.sh").write <<~SH
      #!/bin/bash
      set -euo pipefail

      source_app="$1"
      target="$HOME/Applications/multi-scale.app"
      staged="$HOME/Applications/.multi-scale.app.installing"
      replaced="$HOME/Applications/.multi-scale.app.replaced"

      mkdir -p "$HOME/Applications"
      rm -rf "$staged" "$replaced"
      /usr/bin/ditto "$source_app" "$staged"
      if [[ -e "$target" ]]; then
        mv "$target" "$replaced"
      fi
      mv "$staged" "$target"
      rm -rf "$replaced"
      /usr/bin/open "$target"
    SH
    chmod 0755, libexec/"install-user-app.sh"
    chmod 0755, libexec/"restore-through-installed.sh"
    bin.install_symlink libexec/"multi-scale.app/Contents/MacOS/multi-scale"
  end

  post_install_steps do
    run "restore-through-installed.sh", args: ["brew install multi-scale"], base: :libexec
    run "install-user-app.sh", args: ["{{libexec}}/multi-scale.app"], base: :libexec,
                                 writable_paths: ["Applications"], writable_base: :home,
                                 print_stdout: true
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
