# PALDYN Homebrew Tap

[PALDYN](https://paldyn.com) 데스크톱 앱의 공식 Homebrew Tap입니다.
Official Homebrew Tap for [PALDYN](https://paldyn.com) macOS desktop applications.

## 앱 설치 / Install

### Branch (Git 클라이언트)

```sh
brew install --cask paldyn/tap/branch
```

- **지원 아키텍처**: Apple Silicon (`arm64`) · Intel (`x64`) 자동 감지
- **최소 요구 사양**: macOS 11 Big Sur 이상
- **자동 업데이트**: 앱 내 자동 업데이터 지원 (`auto_updates true`), 터미널 업데이트 시 `brew upgrade --cask paldyn/tap/branch`

### QueryBase (데이터베이스 클라이언트)

```sh
brew install --cask paldyn/tap/querybase
```

- **지원 아키텍처**: Apple Silicon (`arm64`) · Intel (`x64`) 자동 감지
- **최소 요구 사양**: macOS 13 Ventura 이상
- **자동 업데이트**: 앱 내 자동 업데이터 지원 (`auto_updates true`), 터미널 업데이트 시 `brew upgrade --cask paldyn/tap/querybase`

---

또는 Tap 등록 후 설치 / Or tap first:

```sh
brew tap paldyn/tap
brew trust paldyn/tap
brew install --cask branch
brew install --cask querybase
```

> Homebrew 5+ 환경에서는 서드파티 Tap 최초 설치 시 신뢰 확인(`brew trust paldyn/tap` 또는 `brew trust --cask paldyn/tap/<앱>`)이 필요할 수 있습니다.
> On Homebrew 5+, run `brew trust paldyn/tap` (or `brew trust --cask paldyn/tap/<app>`) once if prompted for tap trust.

## 제거 / Uninstall

```sh
brew uninstall --cask paldyn/tap/branch
brew uninstall --cask paldyn/tap/querybase
```

로컬 앱 설정 및 캐시까지 함께 제거하려면 / To also remove app data and caches:

```sh
brew uninstall --zap --cask paldyn/tap/branch
brew uninstall --zap --cask paldyn/tap/querybase
```

## 링크 / Links

- Branch 공식 홈페이지: https://paldyn.com/branch/
- Branch 릴리즈 노트 및 직접 다운로드: https://github.com/paldyn/Branch-releases/releases
- QueryBase 공식 홈페이지: https://paldyn.com/querybase/
- QueryBase 릴리즈 노트 및 직접 다운로드: https://github.com/paldyn/QueryBase-releases/releases
