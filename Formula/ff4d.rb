# The Homebrew formula. packaging/build.sh fills in the blanks and saves the result to dist/ff4d.rb.
class Ff4d < Formula
  desc "Compress a video to fit under a file size, for Discord and other chat apps"
  homepage "https://github.com/zfleeman/ffmpeg4discord"
  version "1.0.0"
  license "GPL-3.0-or-later"

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/zfleeman/ffmpeg4discord/releases/download/v1.0.0/ff4d-darwin-arm64.tar.gz"
      sha256 "f2172bfd64ca52583ab25d8ed76959ccbadea08b1c14234ae90ef869b4d41847"
    end
    on_intel do
      url "https://github.com/zfleeman/ffmpeg4discord/releases/download/v1.0.0/ff4d-darwin-amd64.tar.gz"
      sha256 "7966af082f5318a6bde343a5c5821dc8ca6be911ff4136e4db42be7239cfe9ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zfleeman/ffmpeg4discord/releases/download/v1.0.0/ff4d-linux-arm64.tar.gz"
      sha256 "d9889610527ca70c2913e5e508e409cfaa35b6846e4c9fb0055c384f8ae8610b"
    end
    on_intel do
      url "https://github.com/zfleeman/ffmpeg4discord/releases/download/v1.0.0/ff4d-linux-amd64.tar.gz"
      sha256 "5a23f2ad7e395384c6dc587581202299315f71f7bf8e45c53a1e4757b3d950b0"
    end
  end

  def install
    bin.install "ff4d"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ff4d --version")
  end
end
