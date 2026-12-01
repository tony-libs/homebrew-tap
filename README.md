# tony-libs Homebrew tap

## todoray

Dooray 업무·위키·캘린더·드라이브·자원 예약을 셸에서 다루는 CLI 다. AI 도구(Claude Code 등)가 그대로 쓸 수 있게 결과를 JSON 으로 낸다.

```bash
brew tap tony-libs/tap
brew install todoray
todoray auth login        # 처음 한 번, Dooray API 토큰 저장
todoray skill install     # AI 도구용 사용법 스킬 설치
```

갱신은 `brew update && brew upgrade todoray` 다. macOS(Apple 칩·Intel)를 지원한다.

`Formula/` 와 Release 는 배포 스크립트가 만든다. 직접 고치지 않는다.
