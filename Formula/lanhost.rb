# 이 파일은 go-lanhost 의 scripts/release.sh 가 만든다. 직접 고치지 않는다.
class Lanhost < Formula
  desc "같은 네트워크 장비의 호스트네임을 IP 로(또는 그 반대로) 찾는 CLI"
  homepage "https://github.com/tony-libs/homebrew-tap"
  version "0.1.0-rc1"

  on_macos do
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0-rc1/lanhost_v0.1.0-rc1_darwin_arm64.tar.gz"
      sha256 "582a65c776371ec1e5db93813a35bc0bf4e15926275817aa4adbb93270814383"
    end
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0-rc1/lanhost_v0.1.0-rc1_darwin_amd64.tar.gz"
      sha256 "9fa62eda0c197c5c63dabfdb9dbfeb81f5860a28790e8e136b1e7733127e16c8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0-rc1/lanhost_v0.1.0-rc1_linux_amd64.tar.gz"
      sha256 "e6ab7505c5ea627b848611374406dc6ef7224f39a899e0c6cc5230d34aef6022"
    end
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0-rc1/lanhost_v0.1.0-rc1_linux_arm64.tar.gz"
      sha256 "f5e9fb0f361f322e1a5d08d36ea1f67091fbaa11514a95495ba6aa58889239d5"
    end
  end

  def install
    bin.install "lanhost"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lanhost version")
  end
end
