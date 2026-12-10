# todoray — 설치·사용 가이드

todoray 는 Dooray 업무·댓글·위키·캘린더·드라이브·자원 예약을 터미널에서 조회하고 다루는 명령행 도구입니다.
결과를 JSON 으로 내기 때문에 Claude Code 같은 AI 도구가 그대로 읽고 쓸 수 있습니다.

> 다른 도구 목록과 공통 설치법은 [tap 첫 화면](https://github.com/tony-libs/homebrew-tap)에 있습니다.

## 1. 설치

지원 환경: **macOS (Apple 칩)**, **Linux (amd64·arm64)**, **Windows (x64·ARM64)**.
macOS·Linux 는 Homebrew, Windows 는 Scoop 으로 설치합니다. GitHub 로그인이나 Go 설치는 필요 없습니다.

### 1-1. macOS·Linux (Homebrew)

```bash
brew tap tony-libs/tap
brew trust --formula tony-libs/tap/todoray   # Homebrew 7 이상: 공식 저장소가 아닌 formula 신뢰 (처음 한 번)
brew install todoray
todoray --version
```

- Homebrew 7 부터는 공식 저장소가 아닌 tap 의 formula 를 `brew trust` 로 신뢰 등록해야 설치됩니다.
  빠뜨리면 신뢰하지 않은 formula 라며 설치가 멈춥니다. `brew --version` 이 7 미만이면 `brew update` 로 올리거나 이 줄을 건너뜁니다.
- Linux 는 [Homebrew on Linux](https://docs.brew.sh/Homebrew-on-Linux) 를 먼저 설치합니다.

| 작업 | 명령 |
|---|---|
| 업데이트 | `brew update && brew upgrade todoray` |
| 삭제 | `brew uninstall todoray` (토큰·설정 `~/.config/todoray` 는 남습니다) |
| 설치 확인 | `brew info todoray` |

### 1-2. Windows (Scoop)

PowerShell 에서 실행합니다. [Scoop](https://scoop.sh) 이 없으면 첫 두 줄로 먼저 설치합니다 (관리자 권한 불필요).

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser   # Scoop 이 없을 때만
Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression          # Scoop 이 없을 때만

scoop bucket add tony-libs https://github.com/tony-libs/scoop-bucket
scoop install todoray
todoray --version
```

| 작업 | 명령 |
|---|---|
| 업데이트 | `scoop update; scoop update todoray` |
| 삭제 | `scoop uninstall todoray` (토큰·설정 `%USERPROFILE%\.config\todoray` 는 남습니다) |
| 설치 확인 | `scoop info todoray` |

- 명령은 **Windows Terminal(PowerShell)** 에서 쓰기를 권장합니다. 예전 `cmd.exe` 창은 한글 결과가 깨질 수 있습니다.
- 서명하지 않은 실행 파일이라 백신·SmartScreen 이 경고할 수 있습니다. 회사 보안 정책으로 막히면 보안 담당에 문의합니다.

## 2. 처음 설정

### 2-1. Dooray API 토큰 만들기

Dooray 웹에서 **개인설정 > API > 개인 인증 토큰** 메뉴로 토큰을 만듭니다.
토큰은 내 계정 권한으로 동작하므로 다른 사람에게 공유하지 않습니다.

### 2-2. 토큰 저장

```bash
todoray auth login              # 프롬프트에 토큰을 붙여 넣습니다 (화면에 보이지 않음)
pbpaste | todoray auth login    # macOS: 클립보드에 복사한 토큰을 바로 저장
```

```powershell
Get-Clipboard | todoray auth login   # Windows PowerShell: 클립보드에 복사한 토큰을 바로 저장
```

- 토큰은 `~/.config/todoray/.token` 에 나만 읽을 수 있는 권한(0600)으로 저장됩니다.
  Windows 는 `%USERPROFILE%\.config\todoray\.token` 이며, 사용자 폴더의 Windows 접근 권한으로 보호됩니다.
- 저장 전에 토큰이 유효한지 Dooray 에 확인합니다. 결과에 내 이름이 나오면 성공입니다.
- `todoray auth login <토큰>` 처럼 명령행에 토큰을 쓰지 않습니다 (셸 기록에 남습니다).

### 2-3. 웹 주소 설정 (권장)

`~/.config/todoray/env` 에 우리 회사 Dooray 웹 주소를 넣으면 결과에 업무·위키 링크(`webUrl`)가 붙습니다.
Windows 는 `%USERPROFILE%\.config\todoray\env` 입니다 (PowerShell: `notepad $env:USERPROFILE\.config\todoray\env`).

```bash
todoray config                  # 설정 파일 위치와 현재 값 확인 (처음 실행하면 파일이 만들어집니다)
```

```ini
# ~/.config/todoray/env
DOORAY_WEB_URL=https://<테넌트>.dooray.com
```

### 2-4. 점검

```bash
todoray doctor
```

토큰·API 연결·웹 주소·AI 스킬 설치 상태를 한 번에 확인합니다. 문제가 있으면 해결 방법을 함께 보여줍니다.

## 3. 자주 쓰는 명령

```bash
todoray project list                                    # 내 프로젝트와 코드 확인
todoray task list <프로젝트> --to me --status open --brief # 내 미완료 업무
todoray task get <프로젝트> 42                           # 업무 상세 (URL 을 그대로 줘도 됩니다)
todoray comment list <업무 URL>                          # 댓글 보기
todoray calendar events --range thisweek                # 이번 주 일정
todoray wiki pages <프로젝트>                            # 위키 페이지 목록
todoray drive ls --path /문서                            # 드라이브 폴더 보기
```

업무는 `<프로젝트> <번호>`, `<프로젝트>/<번호>`, 업무 ID, 웹 URL 어느 형식으로든 가리킬 수 있습니다.

### 여러 프로젝트의 업무를 한 번에 — 프로젝트 묶음

자주 보는 프로젝트를 묶어 두면 `@이름` 으로 한 번에 조회합니다.

```bash
todoray project group-add work <프로젝트1> <프로젝트2>    # 묶음 만들기
todoray task list @work --to me --status open --brief   # 묶음 전체에서 내 업무
todoray project groups                                  # 묶음 목록
```

### 도움말

```bash
todoray help                    # 전체 명령 목록
todoray help task list          # 명령별 플래그·출력·예시
todoray help recipes            # 자주 쓰는 작업 흐름
```

## 4. AI 도구(Claude Code)에서 쓰기

```bash
todoray skill install           # Claude Code·Codex 에 todoray 사용법 스킬 설치
```

설치 후 Claude Code 에 "내 두레이 업무 보여줘", "이 업무 URL 요약해줘" 처럼 말하면 todoray 로 처리합니다.

- 조회 명령은 바로 실행하고, 등록·수정·삭제는 실행 전에 확인을 받도록 스킬에 적혀 있습니다.
- 조회 명령마다 뜨는 승인 창을 줄이려면, 아래 명령이 출력하는 규칙을 `~/.claude/settings.json` 의 `permissions.allow` 에 넣습니다.

  ```bash
  todoray skill permissions       # 조회 전용 명령의 Bash(...) 허용 규칙 출력
  ```

- todoray 를 업데이트한 뒤에는 `todoray skill install` 을 다시 실행해 스킬도 최신으로 맞춥니다.

## 5. 할 수 없는 것

메신저 전송, 프로젝트·멤버 설정 변경, 영구 삭제, 외부 공유 링크 생성은 todoray 에 없습니다 (실수로 인한 외부 노출 방지).
Dooray API 자체의 제약은 `todoray help limits` 에 정리되어 있습니다.

## 6. 문제 해결

| 증상 | 해결 |
|---|---|
| 종료 코드 3, `"kind": "auth"` | 토큰이 없거나 만료되었습니다. `todoray auth login` 을 다시 실행합니다 |
| 토큰 파일 권한 오류 (macOS·Linux) | `chmod 600 ~/.config/todoray/.token` |
| 결과에 `webUrl` 이 없음 | `~/.config/todoray/env` 에 `DOORAY_WEB_URL` 을 넣습니다 |
| 이름으로 사람·프로젝트를 못 찾음 | 오류의 `hint` 에 나온 명령으로 후보를 확인하고 ID 로 다시 시도합니다 |
| 큰 파일 송수신이 끊김 | `--timeout 5m` 처럼 제한 시간을 늘립니다 |
| `brew upgrade` 해도 버전이 그대로 | `brew update` 를 먼저 실행합니다. `which todoray` 로 다른 위치의 todoray 가 먼저 잡히는지 확인합니다 |
| Windows 에서 한글이 깨짐 | Windows Terminal 에서 실행합니다. `cmd.exe` 라면 `chcp 65001` 로 UTF-8 로 바꿉니다 |
| `scoop update todoray` 해도 버전이 그대로 | `scoop update` 로 bucket 을 먼저 갱신합니다 |

오류는 stderr 에 JSON 으로 나옵니다. 종료 코드: `0` 성공, `1` API·입출력 오류, `2` 사용법 오류, `3` 인증 오류.
