# 이 파일은 tTerm 의 scripts/release.sh 가 만든다. 직접 고치지 않는다.
class Tterm < Formula
  desc "SSH gateway 를 거쳐 대상 시스템에 명령을 보내는 AI 에이전트용 CLI (위험 명령 승인)"
  homepage "https://github.com/tony-libs/homebrew-tap"
  version "0.3.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/tterm-v0.3.0/tterm_v0.3.0_darwin_arm64.tar.gz"
      sha256 "9f47a2602e3cd78db186b0378a47c1a9ccc05bcac9e9782baa1bac8b13857b63"
    end
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/tterm-v0.3.0/tterm_v0.3.0_darwin_amd64.tar.gz"
      sha256 "f89def2e9cb726e58e62e04093ae5deec50852c32ffe9763ff313c0528d16c57"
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
