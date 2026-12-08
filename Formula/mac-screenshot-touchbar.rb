class MacScreenshotTouchbar < Formula
  desc "Send screenshots to a custom folder and add a Touch Bar camera button"
  homepage "https://github.com/mteguhfh/mac-screenshot-touchbar"
  url "https://github.com/mteguhfh/mac-screenshot-touchbar/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "caae67b31e3d52d9ac21f5c6a802c27a7c7a25fe3d791732466e185f117cde68"
  license "MIT"

  depends_on :macos

  def install
    libexec.install "install.sh", "uninstall.sh", "screenshot-clipboard.sh",
                  "screenshot-clipboard-watch.swift", Dir["bin/*"]
    chmod 0755, libexec/"install.sh"
    chmod 0755, libexec/"uninstall.sh"
    chmod 0755, libexec/"screenshot-clipboard.sh"
    chmod 0644, libexec/"screenshot-clipboard-watch.swift"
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

      Want every new screenshot on the clipboard too, ready for Cmd+V?
        mac-screenshot-touchbar install --clipboard

      Check the state, or undo everything:
        mac-screenshot-touchbar check
        mac-screenshot-touchbar uninstall

      Camera button missing even though check says installed? The Touch Bar has
      not re-read the setting. Restart it without changing anything:
        mac-screenshot-touchbar reload
    EOS
  end

  test do
    assert_match "screenshot folder", shell_output("#{bin}/mac-screenshot-touchbar check")
    assert_match "--clipboard", shell_output("#{bin}/mac-screenshot-touchbar help")
    assert_match "reload", shell_output("#{bin}/mac-screenshot-touchbar help")
    assert_match "uninstall", shell_output("#{bin}/mac-screenshot-touchbar help")
  end
end
