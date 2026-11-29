class Heox < Formula
  desc "Native macOS app for Denon/HEOS speakers"
  homepage "https://github.com/ezeql/heox"
  url "https://github.com/ezeql/heox/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "ee0c245d2d58571ed99f71afca6d57c19c37620e1ca10b4f654b799dc504b1d1"
  head "https://github.com/ezeql/heox.git", branch: "main"

  depends_on xcode: ["16.0", :build]
  # Most SoundCloud tracks are HLS only now; ffmpeg converts them for the speaker.
  depends_on "ffmpeg"
  depends_on macos: :sequoia

  def install
    system "make", "app", "CONFIG=release", "SWIFTFLAGS=--disable-sandbox"
    prefix.install ".build/release/Heox.app"
  end

  def caveats
    <<~EOS
      To open Heox from Applications, Launchpad and Spotlight:
        ln -sf #{opt_prefix}/Heox.app /Applications/Heox.app

      macOS has to let it reach the speakers, and let them reach it:
        - Local Network: allow Heox when it asks (System Settings >
          Privacy & Security > Local Network).
        - With the firewall on, allow incoming connections for Heox: the
          speaker fetches converted SoundCloud tracks from it.

      Links from sites other than SoundCloud need yt-dlp:
        brew install yt-dlp
    EOS
  end

  test do
    assert_predicate prefix/"Heox.app/Contents/MacOS/Heox", :executable?
  end
end
