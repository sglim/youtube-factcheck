# youtube-factcheck

유튜브 영상의 자막을 추출하고, 핵심 주장을 웹 검색으로 팩트체크하는 [Claude Code](https://claude.com/claude-code) 커스텀 커맨드입니다.

## 기능

- 유튜브 영상 자막 자동 추출 (한국어/영어, 수동/자동생성)
- 내용 요약 및 핵심 주장 식별
- 웹 검색 기반 팩트체크 (사실/대체로 사실/절반의 사실/대체로 거짓/거짓/검증 불가)
- 수치/통계 심층 검증 (원출처 추적, 기관별 편차, 시계열 맥락)
- 뉘앙스 분석 (논조 판별, 수사적 기법 식별, 생략된 맥락)
- 종합 신뢰도 평가

## 요구 사항

- [Claude Code](https://claude.com/claude-code) (Anthropic CLI)
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) (자막 추출용)

## 설치

### 자동 설치

```bash
git clone https://github.com/sglim/youtube-factcheck.git
cd youtube-factcheck
chmod +x install.sh
./install.sh
```

### 수동 설치

`youtube-factcheck.md` 파일을 `~/.claude/commands/`에 복사합니다:

```bash
mkdir -p ~/.claude/commands
cp youtube-factcheck.md ~/.claude/commands/
```

## 사용법

Claude Code에서:

```
/youtube-factcheck https://www.youtube.com/watch?v=VIDEO_ID
```

## 출력 예시

팩트체크 보고서는 다음 구조로 출력됩니다:

- **영상 요약** - 전체 내용 3~5문장 요약
- **팩트체크 결과** - 주장별 판정, 근거, 수치 검증, 출처
- **뉘앙스 분석** - 논조, 수사적 기법, 생략된 맥락
- **종합 평가** - 전체 신뢰도, 주요 문제점, 편향 수준

## 라이선스

MIT
