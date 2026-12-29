class AsternodSource < Formula
  desc "Native Git client for macOS (local source build)"
  homepage "https://github.com/Quantiq-Studio/asternod"
  url "https://github.com/Quantiq-Studio/asternod/archive/05d61ac92cacf2292b906e0fe955c405a33c64a0.tar.gz"
  version "0.9.2"
  sha256 "b82ddb1eb037eaf27cf2e242610f49db0b49ebc73e9707cb7d17965cf7fa65c2"
  license "MIT"
  revision 1

  depends_on xcode: ["15.0", :build]
  depends_on macos: :sonoma

  def install
    # SwiftUI macro expansion cannot create a nested sandbox in Homebrew's
    # existing build sandbox. Keep Homebrew's outer sandbox enabled; disable
    # only the compiler's nested subprocess sandbox when the flag exists.
    swift_help = Utils.safe_popen_read("xcrun", "swiftc", "-help-hidden")
    if swift_help.include?("-disable-sandbox")
      inreplace "build.sh", "xcrun swiftc -swift-version", "xcrun swiftc -disable-sandbox -swift-version"
    end
    system "./build.sh"
    prefix.install "build/Asternod.app"
    (bin/"asternod").write <<~EOS
      #!/bin/bash
      if [[ "$1" == "--version" ]]; then
        /usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "#{opt_prefix}/Asternod.app/Contents/Info.plist"
      else
        /usr/bin/open "#{opt_prefix}/Asternod.app"
      fi
    EOS
    chmod 0755, bin/"asternod"
  end

  def caveats
    <<~EOS
      Start Asternod with: asternod
      The native application is installed in #{opt_prefix}/Asternod.app.
      This formula compiles the MIT-licensed source locally; a notarized
      precompiled cask is not included in this release.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/asternod --version").strip
    system "/usr/bin/codesign", "--verify", "--strict", prefix/"Asternod.app"
  end
end
