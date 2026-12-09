# 이 파일은 tTerm 의 scripts/release.sh 가 만든다. 직접 고치지 않는다.
class Tterm < Formula
  desc "SSH gateway 를 거쳐 대상 시스템에 명령을 보내는 AI 에이전트용 CLI (위험 명령 승인)"
  homepage "https://github.com/tony-libs/homebrew-tap"
  version "0.3.2"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/tterm-v0.3.2/tterm_v0.3.2_darwin_arm64.tar.gz"
      sha256 "879dafd504fd09846ff12ab7f88283529704a86a1f0e73a564b1a892fe2abd29"
    end
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/tterm-v0.3.2/tterm_v0.3.2_darwin_amd64.tar.gz"
      sha256 "d1609781162ff1cde5ad3ed87d75d7d062af8e5c8a2a6b44364e6a85215d34b7"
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
