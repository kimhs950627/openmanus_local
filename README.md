# 📱 OpenManus Local Setup Guides

> **OpenManus + Gemma 4 Free Tier** 로컬 설치 및 외부 저장소 연동 가이드 모음

---

## 📁 파일 목록

| 파일 | 설명 |
|------|------|
| [`openmanus_tutorial_with_mcp.html`](./openmanus_tutorial_with_mcp.html) | Windows (WSL2) 기반 OpenManus 설치 + GitHub / Google Drive / OneDrive / NAS MCP 연동 가이드 |
| [`openmanus_galaxy_droiddesk_guide.html`](./openmanus_galaxy_droiddesk_guide.html) | Galaxy Note20 (DroidDesk) 기반 OpenManus 설치 가이드 — No Root, ARM64 Chromium 연결 포함 |

---

## 🚀 빠른 시작

### Windows (WSL2) 환경
1. `openmanus_tutorial_with_mcp.html` 을 브라우저로 열어 순서대로 따라합니다.
2. 1부: 기본 설치 (Gemma 4 API Key → WSL2 Ubuntu → OpenManus 설치)
3. 2부: MCP 연동 (GitHub / Google Drive / OneDrive / NAS)

### Galaxy Note20 (DroidDesk) 환경
1. `openmanus_galaxy_droiddesk_guide.html` 을 브라우저로 열어 순서대로 따라합니다.
2. DroidDesk APK 설치 → Ubuntu 자동 셋업 → OpenManus 설치
3. ARM64 전용 Chromium 연결 및 `--no-sandbox` 패치 포함

---

## ⚙️ 공통 스펙

| 항목 | 값 |
|------|----|
| AI 모델 | Gemma 4 31B (`gemma-4-31b-it`) |
| API | Google AI Studio Free Tier (분당 15 RPM) |
| Python | 3.12 |
| 브라우저 자동화 | Playwright + Chromium |
| MCP 지원 | GitHub, Google Drive, OneDrive, NAS (ipTIME FTP) |

---

## 📌 주의사항

- **Free Tier 제한**: 분당 15 RPM, 하루 1,500 request. 복잡한 작업은 짧게 나눠서 요청하세요.
- **Galaxy Note20**: ARM64 환경에서 `playwright install chromium` 직접 불가. 가이드의 수동 Chromium 경로 연결 단계를 반드시 따르세요.
- **MCP 실행**: MCP 연동 시 `python main.py` 대신 `python run_mcp.py -i` 로 실행해야 합니다.

---

## 🔗 참고

- [OpenManus GitHub](https://github.com/FoundationAgents/OpenManus)
- [Google AI Studio (API Key 발급)](https://aistudio.google.com/apikey)
- [DroidDesk GitHub](https://github.com/orailnoor/DroidDesk)
- [GitHub Student Benefits](https://education.github.com)

---

## 🪟 Windows 자동 설치기 (Batch 파일)

### `setup_openmanus_windows.bat`

바탕화면에 이 파일을 저장하고 **더블클릭** 하면, 단계별 대화형 메뉴가 실행됩니다.

```
 ╔══════════════════════════════════════════════════╗
 ║       OpenManus + Gemma 4  Windows 설치기        ║
 ╚══════════════════════════════════════════════════╝

  [1]  STEP 1 : WSL2 + Ubuntu 설치  (최초 1회)
  [2]  STEP 2 : Ubuntu 개발 도구 설치
  [3]  STEP 3 : OpenManus 다운로드 및 라이브러리 설치
  [4]  STEP 4 : Gemini API Key 등록
  [5]  STEP 5 : config.toml 자동 생성
  [6]  STEP 6 : RPM 제한 대응 .env 생성
  ─────────────────────────────────────────────────
  [7]  OpenManus 실행  (일반 모드)
  [8]  OpenManus 실행  (MCP 모드)
  [9]  OpenManus 실행  (NAS Z드라이브 마운트 + MCP)
  ─────────────────────────────────────────────────
  [10] MCP 설정 마법사  (GitHub / GDrive / OneDrive / NAS)
  [11] Ubuntu WSL 터미널 열기
```

> ⚠️ **관리자 권한으로 실행** 하세요. (파일 우클릭 → "관리자 권한으로 실행")
