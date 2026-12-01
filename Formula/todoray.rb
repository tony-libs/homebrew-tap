# 이 파일은 go-dooray 의 scripts/release.sh 가 만든다. 직접 고치지 않는다.
class Todoray < Formula
  desc "Dooray 업무·위키·캘린더·드라이브·자원 예약을 셸에서 다루는 CLI"
  homepage "https://github.com/tony-libs/homebrew-tap"
  version "0.4.4"

  on_macos do
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/v0.4.4/todoray_v0.4.4_darwin_arm64.tar.gz"
      sha256 "0ba1a0db10ce662018667d37767bfec48f03ecb1fc6558e5f02a12f41919233a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/v0.4.4/todoray_v0.4.4_linux_amd64.tar.gz"
      sha256 "f5e15e10d59e92dd654266104c83f40042d19021c60467ecbfbd2bbfa9b6d1a0"
    end
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/v0.4.4/todoray_v0.4.4_linux_arm64.tar.gz"
      sha256 "3bbf02e66956327d5a6895746119ef1306baf23da6ea0bc6d1272381588b44b8"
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
