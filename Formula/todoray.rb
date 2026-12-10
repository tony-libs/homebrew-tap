# 이 파일은 go-dooray 의 scripts/release.sh 가 만든다. 직접 고치지 않는다.
class Todoray < Formula
  desc "Dooray 업무·위키·캘린더·드라이브·자원 예약을 셸에서 다루는 CLI"
  homepage "https://github.com/tony-libs/homebrew-tap"
  version "0.4.5"

  on_macos do
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/todoray-v0.4.5/todoray_v0.4.5_darwin_arm64.tar.gz"
      sha256 "0fb79963bbe7685c59ea45908eebdbaf5114a2d08e7a1fea3b70ac5e2ff045eb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/todoray-v0.4.5/todoray_v0.4.5_linux_amd64.tar.gz"
      sha256 "02d8f4109f34611cc5f8e8fff813515f47350fdb9f6f4b0901d2f1b07799bb70"
    end
    on_arm do
      url "https://github.com/tony-libs/homebrew-tap/releases/download/todoray-v0.4.5/todoray_v0.4.5_linux_arm64.tar.gz"
      sha256 "1b6a5492e252b27d94fd1e821ff4703b40d7b992f708b3494fa5ffb66602014c"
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
