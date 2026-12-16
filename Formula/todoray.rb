# 이 파일은 go-dooray 의 scripts/release.sh 가 만든다. 직접 고치지 않는다.
class Todoray < Formula
  desc "Dooray 업무·위키·캘린더·드라이브·자원 예약을 셸에서 다루는 CLI"
  homepage "https://github.com/tony-libs/homebrew-tap"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/todoray-v0.6.0/todoray_v0.6.0_darwin_arm64.tar.gz"
      sha256 "bfc7ee65a89e3ce869393d01db747b16f06dbc0452079cb43083d6214afc4e12"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/todoray-v0.6.0/todoray_v0.6.0_linux_amd64.tar.gz"
      sha256 "bdb576ed95d65bda5a56b92660fb5762a828e69339a663db4c3b5534af04a803"
    end
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/todoray-v0.6.0/todoray_v0.6.0_linux_arm64.tar.gz"
      sha256 "528b5e57a8c771dc7ce375038b20f0d2ec142cd14d632446cbf4314993eab565"
    end
  end

  def install
    bin.install "todoray"
  end

  def caveats
    <<~EOS
      처음 한 번 토큰을 저장한다:  todoray auth login
      AI 도구용 스킬 설치·갱신:     todoray skill install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/todoray version --compact")
  end
end
