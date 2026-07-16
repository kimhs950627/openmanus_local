@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

:: =====================================================
:: OpenManus Windows Setup & Launcher
:: Repo  : kimhs950627/openmanus_local
:: Target: Windows 11, WSL2 + Ubuntu-24.04
:: =====================================================

:MAIN_MENU
cls
echo.
echo  ╔══════════════════════════════════════════════════╗
echo  ║       OpenManus + Gemma 4  Windows 설치기        ║
echo  ║       github.com/kimhs950627/openmanus_local     ║
echo  ╚══════════════════════════════════════════════════╝
echo.
echo  [1]  STEP 1 : WSL2 + Ubuntu 설치  (최초 1회)
echo  [2]  STEP 2 : Ubuntu 개발 도구 설치
echo  [3]  STEP 3 : OpenManus 다운로드 및 라이브러리 설치
echo  [4]  STEP 4 : Gemini API Key 등록
echo  [5]  STEP 5 : config.toml 자동 생성
echo  [6]  STEP 6 : RPM 제한 대응 .env 생성
echo  ─────────────────────────────────────────────────
echo  [7]  OpenManus 실행  ^(일반 모드^)
echo  [8]  OpenManus 실행  ^(MCP 모드 — 외부 연동^)
echo  [9]  OpenManus 실행  ^(NAS Z드라이브 마운트 + MCP^)
echo  ─────────────────────────────────────────────────
echo  [10] MCP 설정 마법사  ^(GitHub / GDrive / OneDrive / NAS^)
echo  [11] Ubuntu WSL 터미널 열기
echo  [0]  종료
echo.
set /p CHOICE="  번호를 입력하고 Enter: "

if "%CHOICE%"=="1"  goto STEP1_WSL
if "%CHOICE%"=="2"  goto STEP2_DEVTOOLS
if "%CHOICE%"=="3"  goto STEP3_OPENMANUS
if "%CHOICE%"=="4"  goto STEP4_APIKEY
if "%CHOICE%"=="5"  goto STEP5_CONFIG
if "%CHOICE%"=="6"  goto STEP6_ENV
if "%CHOICE%"=="7"  goto RUN_NORMAL
if "%CHOICE%"=="8"  goto RUN_MCP
if "%CHOICE%"=="9"  goto RUN_NAS_MCP
if "%CHOICE%"=="10" goto MCP_WIZARD
if "%CHOICE%"=="11" goto OPEN_TERMINAL
if "%CHOICE%"=="0"  exit /b
goto MAIN_MENU


:: =====================================================
:STEP1_WSL
cls
echo.
echo  ┌─────────────────────────────────────────────────┐
echo  │  STEP 1 : WSL2 + Ubuntu-24.04 설치              │
echo  └─────────────────────────────────────────────────┘
echo.
echo  관리자 권한이 필요합니다.
echo  설치 후 PC를 재부팅해야 합니다.
echo.
set /p CONFIRM="  시작하시겠습니까? (Y/N): "
if /i not "%CONFIRM%"=="Y" goto MAIN_MENU

echo.
echo  [실행 중] wsl --install -d Ubuntu-24.04
wsl --install -d Ubuntu-24.04
echo.
echo  ✅ 설치 명령 완료.
echo     재부팅 후 Ubuntu 설정창이 자동으로 열립니다.
echo     UNIX 아이디 (영어 소문자)와 비밀번호를 설정하세요.
echo.
pause
goto MAIN_MENU


:: =====================================================
:STEP2_DEVTOOLS
cls
echo.
echo  ┌─────────────────────────────────────────────────┐
echo  │  STEP 2 : Ubuntu 개발 도구 설치                  │
echo  └─────────────────────────────────────────────────┘
echo.
echo  Ubuntu 안에서 아래 패키지들을 설치합니다:
echo    git, curl, build-essential, nodejs, npm,
echo    Python 패키지 도구(uv), Playwright 의존성
echo.
set /p CONFIRM="  시작하시겠습니까? (Y/N): "
if /i not "%CONFIRM%"=="Y" goto MAIN_MENU

echo.
echo  [실행 중] Ubuntu 패키지 업데이트 및 설치...
wsl -d Ubuntu-24.04 -- bash -ic "sudo apt update && sudo apt upgrade -y"
wsl -d Ubuntu-24.04 -- bash -ic "sudo apt install -y git curl build-essential nodejs npm"
wsl -d Ubuntu-24.04 -- bash -ic "curl -LsSf https://astral.sh/uv/install.sh | sh && source ~/.bashrc"
wsl -d Ubuntu-24.04 -- bash -ic "sudo apt install -y libglib2.0-0 libnss3 libnspr4 libdbus-1-3 libatk1.0-0 libatk-bridge2.0-0 libcups2 libdrm2 libxcb1 libxkbcommon0 libx11-6 libxcomposite1 libxdamage1 libxext6 libxfixes3 libxrandr2 libgbm1 libpango-1.0-0 libcairo2 libasound2t64"
echo.
echo  ✅ 개발 도구 설치 완료.
pause
goto MAIN_MENU


:: =====================================================
:STEP3_OPENMANUS
cls
echo.
echo  ┌─────────────────────────────────────────────────┐
echo  │  STEP 3 : OpenManus 다운로드 및 설치             │
echo  └─────────────────────────────────────────────────┘
echo.
echo  Ubuntu 안에서 실행합니다 (3~10분 소요):
echo    - git clone FoundationAgents/OpenManus
echo    - Python 3.12 가상환경 생성
echo    - requirements.txt 라이브러리 설치
echo    - Playwright Chromium 브라우저 설치
echo.
set /p CONFIRM="  시작하시겠습니까? (Y/N): "
if /i not "%CONFIRM%"=="Y" goto MAIN_MENU

echo.
wsl -d Ubuntu-24.04 -- bash -ic "cd ~ && git clone https://github.com/FoundationAgents/OpenManus.git"
wsl -d Ubuntu-24.04 -- bash -ic "cd ~/OpenManus && uv venv --python 3.12 && source .venv/bin/activate && uv pip install -r requirements.txt"
wsl -d Ubuntu-24.04 -- bash -ic "cd ~/OpenManus && source .venv/bin/activate && playwright install chromium"
echo.
echo  ✅ OpenManus 설치 완료.
pause
goto MAIN_MENU


:: =====================================================
:STEP4_APIKEY
cls
echo.
echo  ┌─────────────────────────────────────────────────┐
echo  │  STEP 4 : Gemini API Key 등록                    │
echo  └─────────────────────────────────────────────────┘
echo.
echo  Google AI Studio에서 발급받은 API Key를 입력합니다.
echo  발급 주소: https://aistudio.google.com/apikey
echo.
set /p APIKEY="  API Key 붙여넣기 (AIzaSy...): "
if "%APIKEY%"=="" (
    echo  [오류] API Key가 비어있습니다.
    pause
    goto MAIN_MENU
)

wsl -d Ubuntu-24.04 -- bash -ic "mkdir -p ~/.secrets && echo 'export GEMINI_API_KEY=\"%APIKEY%\"' > ~/.secrets/gemini.env && chmod 600 ~/.secrets/gemini.env"
wsl -d Ubuntu-24.04 -- bash -ic "grep -q 'source ~/.secrets/gemini.env' ~/.bashrc || echo 'source ~/.secrets/gemini.env' >> ~/.bashrc"
echo.
echo  ✅ API Key 저장 완료.
echo.
echo  확인 중...
wsl -d Ubuntu-24.04 -- bash -ic "source ~/.bashrc && echo '저장된 키: '${GEMINI_API_KEY:0:10}..."
pause
goto MAIN_MENU


:: =====================================================
:STEP5_CONFIG
cls
echo.
echo  ┌─────────────────────────────────────────────────┐
echo  │  STEP 5 : config.toml 자동 생성                  │
echo  └─────────────────────────────────────────────────┘
echo.
echo  Gemma 4 + 무료 API 최적화 설정을 자동으로 작성합니다.
echo.
set /p CONFIRM="  시작하시겠습니까? (Y/N): "
if /i not "%CONFIRM%"=="Y" goto MAIN_MENU

wsl -d Ubuntu-24.04 -- bash -ic "cp ~/OpenManus/config/config.example.toml ~/OpenManus/config/config.toml 2>/dev/null; cat > ~/OpenManus/config/config.toml << 'TOMLEOF'
[llm]
model = \"gemma-4-31b-it\"
base_url = \"https://generativelanguage.googleapis.com/v1beta/openai/\"
api_key = \"${GEMINI_API_KEY}\"
max_tokens = 4096
temperature = 0.0
request_timeout = 120

[llm.vision]
model = \"gemma-4-31b-it\"
base_url = \"https://generativelanguage.googleapis.com/v1beta/openai/\"
api_key = \"${GEMINI_API_KEY}\"
max_tokens = 4096
temperature = 0.0

[agent]
max_steps = 15

[browser]
headless = true

[search]
engine = \"DuckDuckGo\"
TOMLEOF"
echo.
echo  ✅ config.toml 생성 완료.
pause
goto MAIN_MENU


:: =====================================================
:STEP6_ENV
cls
echo.
echo  ┌─────────────────────────────────────────────────┐
echo  │  STEP 6 : RPM 제한 대응 .env 생성                │
echo  └─────────────────────────────────────────────────┘
echo.
echo  무료 Gemma 4 API의 분당 15 요청 제한에 대응합니다.
echo  요청 실패 시 5초 대기 후 최대 3회 재시도합니다.
echo.
wsl -d Ubuntu-24.04 -- bash -ic "printf 'REQUEST_RETRY_TIMES=3\nREQUEST_RETRY_DELAY=5\n' > ~/OpenManus/.env"
echo.
echo  ✅ .env 파일 생성 완료.
pause
goto MAIN_MENU


:: =====================================================
:RUN_NORMAL
cls
echo.
echo  ┌─────────────────────────────────────────────────┐
echo  │  OpenManus 실행 — 일반 모드                      │
echo  └─────────────────────────────────────────────────┘
echo.
echo  웹 검색, 파이썬 코드 실행, 파일 저장 기능을 사용합니다.
echo  (GitHub / Google Drive 등 외부 연동 없음)
echo.
wsl -d Ubuntu-24.04 -- bash -ic "cd ~/OpenManus && source ~/.bashrc && source .venv/bin/activate && python main.py"
pause
goto MAIN_MENU


:: =====================================================
:RUN_MCP
cls
echo.
echo  ┌─────────────────────────────────────────────────┐
echo  │  OpenManus 실행 — MCP 모드                       │
echo  └─────────────────────────────────────────────────┘
echo.
echo  GitHub / Google Drive / OneDrive / NAS 연동 포함.
echo  (mcp.json 설정이 완료되어 있어야 합니다)
echo.
wsl -d Ubuntu-24.04 -- bash -ic "cd ~/OpenManus && source ~/.bashrc && source .venv/bin/activate && python run_mcp.py -i"
pause
goto MAIN_MENU


:: =====================================================
:RUN_NAS_MCP
cls
echo.
echo  ┌─────────────────────────────────────────────────┐
echo  │  OpenManus 실행 — NAS 마운트 + MCP 모드          │
echo  └─────────────────────────────────────────────────┘
echo.
echo  Z: 드라이브를 WSL에 자동 마운트 후 MCP 모드를 시작합니다.
echo  (사전에 Windows 탐색기에서 Z: 드라이브 연결 필요)
echo.
echo  [1단계] Z: 드라이브를 WSL /mnt/z 에 마운트...
wsl -d Ubuntu-24.04 -u root -- mkdir -p /mnt/z
wsl -d Ubuntu-24.04 -u root -- mount -t drvfs Z: /mnt/z
echo  [2단계] OpenManus MCP 모드 실행...
wsl -d Ubuntu-24.04 -- bash -ic "cd ~/OpenManus && source ~/.bashrc && source .venv/bin/activate && python run_mcp.py -i"
pause
goto MAIN_MENU


:: =====================================================
:MCP_WIZARD
cls
echo.
echo  ┌─────────────────────────────────────────────────┐
echo  │  MCP 설정 마법사                                  │
echo  └─────────────────────────────────────────────────┘
echo.
echo  연결할 서비스를 선택하세요 (중복 선택 가능):
echo.
echo  [1] GitHub
echo  [2] Google Drive
echo  [3] OneDrive
echo  [4] NAS (ipTIME, sshfs 경로)
echo  [5] 현재 mcp.json 내용 확인
echo  [0] 메인으로 돌아가기
echo.
set /p MCP_CHOICE="  번호 선택: "

if "%MCP_CHOICE%"=="1" goto MCP_GITHUB
if "%MCP_CHOICE%"=="2" goto MCP_GDRIVE
if "%MCP_CHOICE%"=="3" goto MCP_ONEDRIVE
if "%MCP_CHOICE%"=="4" goto MCP_NAS
if "%MCP_CHOICE%"=="5" goto MCP_SHOW
if "%MCP_CHOICE%"=="0" goto MAIN_MENU
goto MCP_WIZARD

:MCP_GITHUB
echo.
set /p GH_PAT="  GitHub Personal Access Token (ghp_...): "
wsl -d Ubuntu-24.04 -- bash -ic "python3 -c \"
import json, os
path = os.path.expanduser('~/OpenManus/config/mcp.json')
try:
    data = json.load(open(path))
except:
    data = {'mcpServers': {}}
data['mcpServers']['github'] = {
    'command': 'npx',
    'args': ['-y', '@modelcontextprotocol/server-github'],
    'env': {'GITHUB_PERSONAL_ACCESS_TOKEN': '%GH_PAT%'}
}
json.dump(data, open(path,'w'), indent=2, ensure_ascii=False)
print('GitHub MCP 등록 완료')
\""
pause
goto MCP_WIZARD

:MCP_GDRIVE
echo.
echo  Google Cloud Console에서 발급한 OAuth JSON 파일 경로를 입력합니다.
echo  (Windows 경로 예: C:\Users\kim\Downloads\gdrive.json)
set /p GDRIVE_WIN_PATH="  파일 경로: "
echo  WSL 경로로 변환 후 복사 중...
for /f "tokens=*" %%i in ('wsl -d Ubuntu-24.04 -- wslpath "%GDRIVE_WIN_PATH%"') do set GDRIVE_WSL_PATH=%%i
wsl -d Ubuntu-24.04 -- bash -ic "mkdir -p ~/.secrets && cp '%GDRIVE_WSL_PATH%' ~/.secrets/gdrive.json && chmod 600 ~/.secrets/gdrive.json"
wsl -d Ubuntu-24.04 -- bash -ic "python3 -c \"
import json, os
path = os.path.expanduser('~/OpenManus/config/mcp.json')
try:
    data = json.load(open(path))
except:
    data = {'mcpServers': {}}
data['mcpServers']['gdrive'] = {
    'command': 'npx',
    'args': ['-y', '@isaacphi/mcp-gdrive'],
    'env': {'GOOGLE_APPLICATION_CREDENTIALS': os.path.expanduser('~/.secrets/gdrive.json')}
}
json.dump(data, open(path,'w'), indent=2, ensure_ascii=False)
print('Google Drive MCP 등록 완료')
\""
pause
goto MCP_WIZARD

:MCP_ONEDRIVE
echo.
set /p OD_CLIENT_ID="  Azure App의 Client ID: "
wsl -d Ubuntu-24.04 -- bash -ic "python3 -c \"
import json, os
path = os.path.expanduser('~/OpenManus/config/mcp.json')
try:
    data = json.load(open(path))
except:
    data = {'mcpServers': {}}
data['mcpServers']['onedrive'] = {
    'command': 'npx',
    'args': ['-y', 'kennyr859-onedrive-mcp'],
    'env': {'MICROSOFT_CLIENT_ID': '%OD_CLIENT_ID%', 'MICROSOFT_TENANT_ID': 'common'}
}
json.dump(data, open(path,'w'), indent=2, ensure_ascii=False)
print('OneDrive MCP 등록 완료')
\""
pause
goto MCP_WIZARD

:MCP_NAS
echo.
wsl -d Ubuntu-24.04 -- bash -ic "python3 -c \"
import json, os
path = os.path.expanduser('~/OpenManus/config/mcp.json')
try:
    data = json.load(open(path))
except:
    data = {'mcpServers': {}}
data['mcpServers']['nas'] = {
    'command': 'npx',
    'args': ['-y', '@modelcontextprotocol/server-filesystem', '/mnt/z']
}
json.dump(data, open(path,'w'), indent=2, ensure_ascii=False)
print('NAS (Z드라이브) MCP 등록 완료')
\""
pause
goto MCP_WIZARD

:MCP_SHOW
echo.
echo  현재 mcp.json 내용:
echo  ─────────────────────────────────────────────────
wsl -d Ubuntu-24.04 -- bash -ic "cat ~/OpenManus/config/mcp.json 2>/dev/null || echo '(파일 없음 — MCP 설정 전입니다)'"
echo  ─────────────────────────────────────────────────
pause
goto MCP_WIZARD


:: =====================================================
:OPEN_TERMINAL
wsl -d Ubuntu-24.04
goto MAIN_MENU
