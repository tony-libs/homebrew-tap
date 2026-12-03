# 이 파일은 go-lanhost 의 scripts/release.sh 가 만든다. 직접 고치지 않는다.
class Lanhost < Formula
  desc "같은 네트워크 장비의 호스트네임을 IP 로(또는 그 반대로) 찾는 CLI"
  homepage "https://github.com/tony-libs/homebrew-tap"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.1/lanhost_v0.1.1_darwin_arm64.tar.gz"
      sha256 "366a4e294494eded53b11375c748a41adbcd4df89ee8b73fa32987438a55e07d"
    end
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.1/lanhost_v0.1.1_darwin_amd64.tar.gz"
      sha256 "02f0a42382c1ccc0df2779a0097fe8d74e3910b4c14f33718b501db5b1884176"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.1/lanhost_v0.1.1_linux_amd64.tar.gz"
      sha256 "1e54192ad003a6ee2277985eec8392dc2d2e74c393501b28991a8f12193654e6"
    end
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.1/lanhost_v0.1.1_linux_arm64.tar.gz"
      sha256 "bfeaeed0dbb857a1db4e421a0f238d35614cd0224a78e3557d622d9d612c16c6"
    end
  end

  def install
    bin.install "lanhost"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lanhost version")
  end
end
