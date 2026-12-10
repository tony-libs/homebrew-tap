# 이 파일은 tTerm 의 scripts/release.sh 가 만든다. 직접 고치지 않는다.
class Tterm < Formula
  desc "SSH gateway 를 거쳐 대상 시스템에 명령을 보내는 AI 에이전트용 CLI (위험 명령 승인)"
  homepage "https://github.com/tony-libs/homebrew-tap"
  version "0.5.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/tterm-v0.5.0/tterm_v0.5.0_darwin_arm64.tar.gz"
      sha256 "8f8e0811a18ffb797e20e66e65ee53a4e1e84ce0e22270a46e80ff9a1848eda6"
    end
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/tterm-v0.5.0/tterm_v0.5.0_darwin_amd64.tar.gz"
      sha256 "8c54caccbcabb8b8d7c1b484c3067a437dfd491db59c4e052a6d7c007fa9842b"
    end
  end

  def install
    bin.install "tterm"
  end

  def caveats
    <<~EOS
      처음:          tterm init  (~/.tTerm/config.ini, hosts/ 편집 후) tterm daemon start
      업그레이드 후: tterm daemon restart && tterm install claude  (daemon·스킬 갱신)
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tterm version")
  end
end
