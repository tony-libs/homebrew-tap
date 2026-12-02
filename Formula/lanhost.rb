# 이 파일은 go-lanhost 의 scripts/release.sh 가 만든다. 직접 고치지 않는다.
class Lanhost < Formula
  desc "같은 네트워크 장비의 호스트네임을 IP 로(또는 그 반대로) 찾는 CLI"
  homepage "https://github.com/tony-libs/homebrew-tap"
  version "0.1.0-rc2"

  on_macos do
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0-rc2/lanhost_v0.1.0-rc2_darwin_arm64.tar.gz"
      sha256 "63179133413563a8debd771835ad5bf3f567ee4ce2788afc1442f93b35e3a168"
    end
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0-rc2/lanhost_v0.1.0-rc2_darwin_amd64.tar.gz"
      sha256 "a4c4cd679ba73442ec543fe246b8b72c045e84dc68bcd6268c05727ea413d70f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0-rc2/lanhost_v0.1.0-rc2_linux_amd64.tar.gz"
      sha256 "fe8a4e5933a65c3a454a70a8deb3f13f385e75c641ee3e8c006a9af4c078b368"
    end
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/lanhost-v0.1.0-rc2/lanhost_v0.1.0-rc2_linux_arm64.tar.gz"
      sha256 "b0664ec3ce374933cc50dfe80ee72fe57466a5ca3638876f31d2eb14ce6f3150"
    end
  end

  def install
    bin.install "lanhost"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lanhost version")
  end
end
