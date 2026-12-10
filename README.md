# tony-libs Homebrew tap

tony-libs 도구를 Homebrew 로 설치하는 배포 저장소입니다.

## 설치

```bash
brew tap tony-libs/tap                       # 처음 한 번
brew trust --formula tony-libs/tap/<도구>    # 도구마다 처음 한 번 (Homebrew 7 이상)
brew install <도구>
```

Homebrew 7 부터는 공식 저장소가 아닌 tap 의 formula 를 `brew trust` 로 신뢰 등록해야 설치됩니다.
이 tap 의 도구를 모두 신뢰하려면 `brew trust --tap tony-libs/tap` 을 씁니다.

업데이트는 `brew update && brew upgrade <도구>` 입니다. GitHub 로그인이나 Go 설치는 필요 없습니다.

Windows 는 Homebrew 를 쓸 수 없어 [tony-libs/scoop-bucket](https://github.com/tony-libs/scoop-bucket) 에서 Scoop 으로 설치합니다.

## 도구

| 도구 | 설명 | 지원 환경 | 가이드 |
|---|---|---|---|
| `todoray` | Dooray 업무·위키·캘린더·드라이브·자원 예약을 셸에서 다루는 CLI (AI 도구용 JSON 출력) | macOS arm64, Linux amd64·arm64 (Windows 는 [scoop-bucket](https://github.com/tony-libs/scoop-bucket)) | [docs/todoray.md](docs/todoray.md) |

## 이 저장소의 규칙

- 도구마다 `Formula/<도구>.rb` 와 `docs/<도구>.md` 를 둡니다.
- Release 태그는 `<도구>-vX.Y.Z` 입니다 (예: `todoray-v0.4.5`). `v0.4.4` 는 이 규칙 이전에 올린 todoray 릴리스입니다.
- `Formula/`·`docs/`·Release 는 각 도구의 배포 스크립트가 만듭니다. 직접 고치지 않습니다.
- 도구를 추가하면 위 표에 한 줄을 더합니다.
