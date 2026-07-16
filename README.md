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
