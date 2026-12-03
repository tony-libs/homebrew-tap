# 이 파일은 go-lanhost 의 scripts/release.sh 가 만든다. 직접 고치지 않는다.
class Lanhost < Formula
  desc "같은 네트워크 장비의 호스트네임을 IP 로(또는 그 반대로) 찾는 CLI"
  homepage "https://github.com/tony-libs/homebrew-tap"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0/lanhost_v0.1.0_darwin_arm64.tar.gz"
      sha256 "e9c9e18d5c5e039473dedba4b740a7b13e8d26a89318c42c4c7fc314150f5d6d"
    end
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0/lanhost_v0.1.0_darwin_amd64.tar.gz"
      sha256 "52a428d08124e1902f9f7e71d764bd9cd8c1674edf969d6555eed95d8cbe5fa1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0/lanhost_v0.1.0_linux_amd64.tar.gz"
      sha256 "5b60710ae66655deacbb1d87f1222d8fba4a044be9e53d9bfabe5941db4321ea"
    end
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0/lanhost_v0.1.0_linux_arm64.tar.gz"
      sha256 "16fc70ad2e353c45768ee2fb10372998b9f39422d4a723e65be9da925639fb3f"
    end
  end

  def install
    bin.install "lanhost"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lanhost version")
  end
end
