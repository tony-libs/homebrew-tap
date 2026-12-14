# 이 파일은 go-dooray 의 scripts/release.sh 가 만든다. 직접 고치지 않는다.
class Todoray < Formula
  desc "Dooray 업무·위키·캘린더·드라이브·자원 예약을 셸에서 다루는 CLI"
  homepage "https://github.com/tony-libs/homebrew-tap"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/todoray-v0.5.0/todoray_v0.5.0_darwin_arm64.tar.gz"
      sha256 "ebde2d92f6b8aef6a36aa5fd17a2b4562f0d03db32d8cbd3bf8f2acb84e38392"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/todoray-v0.5.0/todoray_v0.5.0_linux_amd64.tar.gz"
      sha256 "a805c0e91a1956bd5bd12b19e79ae2f0cca7f018b5e4460d5e14dd16e5b9f9b2"
    end
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/todoray-v0.5.0/todoray_v0.5.0_linux_arm64.tar.gz"
      sha256 "2161e1cf53a08855f93a9556b2738c92fafa2c28fbe29284432cff7760204496"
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
