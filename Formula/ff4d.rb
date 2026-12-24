# The Homebrew formula. packaging/build.sh fills in the blanks and saves the result to dist/ff4d.rb.
class Ff4d < Formula
  desc "Compress a video to fit under a file size, for Discord and other chat apps"
  homepage "https://github.com/zfleeman/ffmpeg4discord"
  version "1.0.1"
  license "GPL-3.0-or-later"

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/zfleeman/ffmpeg4discord/releases/download/v1.0.1/ff4d-darwin-arm64.tar.gz"
      sha256 "2a76296aeb0f4aee71b90616f4c22d40c31ed56c5b38119aa32d467f155a70c9"
    end
    on_intel do
      url "https://github.com/zfleeman/ffmpeg4discord/releases/download/v1.0.1/ff4d-darwin-amd64.tar.gz"
      sha256 "47aa585b86d843069c2f6e929f4e995411a1e0b34970d8aa425aefb2bc5655ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zfleeman/ffmpeg4discord/releases/download/v1.0.1/ff4d-linux-arm64.tar.gz"
      sha256 "16afaa7e46700dfec4d2226df3cfe4255373a08345fbe6024ad9df4322eecd93"
    end
    on_intel do
      url "https://github.com/zfleeman/ffmpeg4discord/releases/download/v1.0.1/ff4d-linux-amd64.tar.gz"
      sha256 "cc341fb5f4547ce6f01cf0107f29ef60beb188b2d845c4946c1254483da045a0"
    end
  end

  def install
    bin.install "ff4d"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ff4d --version")
  end
end
