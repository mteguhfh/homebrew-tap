class MacScreenshotTouchbar < Formula
  desc "Send screenshots to a custom folder and add a Touch Bar camera button"
  homepage "https://github.com/mteguhfh/mac-screenshot-touchbar"
  url "https://github.com/mteguhfh/mac-screenshot-touchbar/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ec7d4c2764fe4cf5760810a732034f390f9ecaeca50fd17c941d13b646ce0dd0"
  license "MIT"

  depends_on :macos

  def install
    libexec.install "install.sh", "uninstall.sh", Dir["bin/*"]
    chmod 0755, libexec/"install.sh"
    chmod 0755, libexec/"uninstall.sh"
    chmod 0755, libexec/"mac-screenshot-touchbar"

    (bin/"mac-screenshot-touchbar").write <<~EOS
      #!/bin/bash
      exec "#{opt_libexec}/mac-screenshot-touchbar" "$@"
    EOS
    chmod 0755, bin/"mac-screenshot-touchbar"
  end

  def caveats
    <<~EOS
      Turn it on for your own account, then tap the camera button on the Touch Bar:
        mac-screenshot-touchbar install

      Check the state, or undo everything:
        mac-screenshot-touchbar check
        mac-screenshot-touchbar uninstall
    EOS
  end

  test do
    assert_match "screenshot folder", shell_output("#{bin}/mac-screenshot-touchbar check")
  end
end
