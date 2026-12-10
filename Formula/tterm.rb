# 이 파일은 tTerm 의 scripts/release.sh 가 만든다. 직접 고치지 않는다.
class Tterm < Formula
  desc "SSH gateway 를 거쳐 대상 시스템에 명령을 보내는 AI 에이전트용 CLI (위험 명령 승인)"
  homepage "https://github.com/tony-libs/homebrew-tap"
  version "0.5.1"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/tterm-v0.5.1/tterm_v0.5.1_darwin_arm64.tar.gz"
      sha256 "cc9e7955dc462b744114083cd52a919286c01210ee55e86e8ce0a966785c5aa7"
    end
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/tterm-v0.5.1/tterm_v0.5.1_darwin_amd64.tar.gz"
      sha256 "84b1a5f1d15281a8720261017a7b5fcad62a8e7b899e33886e4a48eaea689f15"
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
