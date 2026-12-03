# 이 파일은 go-lanhost 의 scripts/release.sh 가 만든다. 직접 고치지 않는다.
class Lanhost < Formula
  desc "같은 네트워크 장비의 호스트네임을 IP 로(또는 그 반대로) 찾는 CLI"
  homepage "https://github.com/tony-libs/homebrew-tap"
  version "0.1.0-rc3"

  on_macos do
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0-rc3/lanhost_v0.1.0-rc3_darwin_arm64.tar.gz"
      sha256 "86256115c3ffe8a7fbd43b0e81df4f2b9d0260e0b0e9eb6943f6213147ee70f5"
    end
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0-rc3/lanhost_v0.1.0-rc3_darwin_amd64.tar.gz"
      sha256 "b464a0081a661991d39308f5affb6826187ab6ade7a350b74047337b7b42e7b8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0-rc3/lanhost_v0.1.0-rc3_linux_amd64.tar.gz"
      sha256 "b81657148542d98423ef04fa56b8aae68d416e2a5a3c7265d9755475d0ef56f5"
    end
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0-rc3/lanhost_v0.1.0-rc3_linux_arm64.tar.gz"
      sha256 "0b53de888f8fd137d3d92f5cebb7390646ddad9166b49d15e1a284f2831d7d3a"
    end
  end

  def install
    bin.install "lanhost"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lanhost version")
  end
end
