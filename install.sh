#!/bin/bash
set -e

COMMANDS_DIR="$HOME/.claude/commands"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE_FILE="$SCRIPT_DIR/youtube-factcheck.md"

echo "=== youtube-factcheck 설치 ==="

# 커맨드 파일 존재 확인
if [ ! -f "$SOURCE_FILE" ]; then
    echo "오류: youtube-factcheck.md 파일을 찾을 수 없습니다."
    echo "이 스크립트를 repo 루트에서 실행해주세요."
    exit 1
fi

# ~/.claude/commands/ 디렉토리 생성
if [ ! -d "$COMMANDS_DIR" ]; then
    echo "디렉토리 생성: $COMMANDS_DIR"
    mkdir -p "$COMMANDS_DIR"
fi

# 커맨드 파일 복사
cp "$SOURCE_FILE" "$COMMANDS_DIR/youtube-factcheck.md"
echo "설치 완료: $COMMANDS_DIR/youtube-factcheck.md"

# yt-dlp 설치 확인
if command -v yt-dlp &> /dev/null; then
    echo "yt-dlp: $(yt-dlp --version) (설치됨)"
else
    echo ""
    echo "주의: yt-dlp가 설치되어 있지 않습니다."
    echo "자막 추출을 위해 yt-dlp를 설치해주세요:"
    echo ""
    echo "  brew install yt-dlp      # macOS"
    echo "  pip install yt-dlp       # pip"
    echo "  pipx install yt-dlp      # pipx"
    echo ""
fi

echo ""
echo "사용법: Claude Code에서 /youtube-factcheck <YouTube URL>"
