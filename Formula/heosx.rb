class Heosx < Formula
  desc "Native macOS app for Denon/HEOS speakers"
  homepage "https://github.com/ezeql/heosx"
  url "https://github.com/ezeql/heosx/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "c6a97aa34b361e82d7ac11f8f2374a6db5194885a66d1ff219dd630c6738581f"
  head "https://github.com/ezeql/heosx.git", branch: "main"

  depends_on xcode: ["16.0", :build]
  # Most SoundCloud tracks are HLS only now; ffmpeg converts them for the speaker.
  depends_on "ffmpeg"
  depends_on macos: :sequoia

  def install
    system "make", "app", "CONFIG=release", "SWIFTFLAGS=--disable-sandbox"
    prefix.install ".build/release/Heosx.app"
  end

  def caveats
    <<~EOS
      To open Heosx from Applications, Launchpad and Spotlight:
        ln -sf #{opt_prefix}/Heosx.app /Applications/Heosx.app

      macOS has to let it reach the speakers, and let them reach it:
        - Local Network: allow Heosx when it asks (System Settings >
          Privacy & Security > Local Network).
        - With the firewall on, allow incoming connections for Heosx: the
          speaker fetches converted SoundCloud tracks from it.

      Links from sites other than SoundCloud need yt-dlp:
        brew install yt-dlp
    EOS
  end

  test do
    assert_predicate prefix/"Heosx.app/Contents/MacOS/Heosx", :executable?
  end
end
