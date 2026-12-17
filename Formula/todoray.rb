# 이 파일은 go-dooray 의 scripts/release.sh 가 만든다. 직접 고치지 않는다.
class Todoray < Formula
  desc "Dooray 업무·위키·캘린더·드라이브·자원 예약을 셸에서 다루는 CLI"
  homepage "https://github.com/tony-libs/homebrew-tap"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/todoray-v0.7.0/todoray_v0.7.0_darwin_arm64.tar.gz"
      sha256 "5043e965d0da17f9c0f13fc35cd4d6049d6a950faf29d16bea736af2b58621ae"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/todoray-v0.7.0/todoray_v0.7.0_linux_amd64.tar.gz"
      sha256 "d08bb0855a298c6c72e3ff85199110aba81377fe5560c458193d0a40c1e05ff3"
    end
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/todoray-v0.7.0/todoray_v0.7.0_linux_arm64.tar.gz"
      sha256 "3bb383d973c04b5aacf8b56febcd3b4cef979d57c61b52e0a5441920805e54ab"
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
