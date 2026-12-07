---
name: modu-ai-daily-research
description: '모두의 AI'(SKT 에이닷올·카카오 톡톡박사·KT 이음큐브, 2026-12-15 출시) 일일 조사를 하고, 출시일에는 종합 연구를 작성해 저장소 저장·Gmail·카카오톡으로 보고한다(「모두의 AI 일일조사해줘」, 평일 08:10 예약 실행).
---

# 모두의 AI 일일조사 스킬

평일 08:10(Asia/Seoul) 예약 작업이 **새 세션**에서 이 스킬을 실행합니다. 새 세션은 이전 대화를 모르므로, 필요한 맥락은 모두 이 폴더와 산출 문서 폴더에서 읽습니다.

## 0. 시작 준비 (반드시 먼저)
1. 작업 브랜치로 이동합니다. 새 세션은 기본 브랜치로 시작하기 때문입니다.
   ```bash
   git fetch origin ccr-76c27eaf-mb6qq6 && git checkout -B ccr-76c27eaf-mb6qq6 origin/ccr-76c27eaf-mb6qq6
   ```
2. 아래 파일을 읽어 기준선을 잡습니다.
   - `references/baseline.md` — 지금까지 확인된 핵심 사실과 판단
   - `checks/source_verification.md`, `checks/security.md` — 검사 규칙
   - `LESSONS.md` — 이전 실수와 교정 사항
   - 산출 폴더의 가장 최근 `Claude_모두의AI_일일조사_*.md` 1개
3. 오늘 날짜를 Asia/Seoul 기준으로 확인합니다(`TZ=Asia/Seoul date +%F`).

## 1. 조사
WebSearch(extended)로 최근 24~72시간 소식을 조사합니다. 검색어에 고객사 정보·개인정보를 넣지 않습니다.
- (a) 1차 출처 우선: 과기정통부(msit.go.kr)·정책브리핑(korea.kr)·NIPA·사업 공고(bizinfo)·SKT·카카오·KT 공식 발표
- (b) 사용 방법: 전화번호, 카카오톡 채널명, IPTV(지니TV) 경로, 본인인증, 출시 시각, 통화료, 사칭 채널
- (c) 이용약관, 개인정보처리방침, 학습 활용 여부, 프롬프트 데이터의 사업자 활용, 데이터 배당(마일리지)·유무료 정책
- (d) 개발자 진입로: 카카오 PlayMCP·플레이툴즈, 정부 AI 에이전트 마켓플레이스·AI 빌더(검수 기준, 개인 개발자 등록, API 키 조건), SKT·KT API·SDK, 공공서비스 연동(올해 31개·내년 15개, KTX 예매·결제·발권, 정부24)
- (e) 기업·업무용 조건, 상업적 이용·재판매, 보안 이슈
- (f) AI 에이전트 신원·위임·책임 기준: 과기정통부 민관 협의체, 디지털 신분증, OBO 토큰, DID, ITU-T 표준, 피클 등 경쟁 에이전트 동향

## 2. 자체 검사 (넘기기 전에 반드시 통과)
- `checks/source_verification.md`의 출처 검증 규칙을 적용합니다. **확인 전까지 다음 단계로 넘기지 않습니다.**
- `checks/security.md`의 보안 점검을 통과해야 저장·발송합니다.

## 3. 보고서 작성·저장
- 오늘이 2026-12-15 이전: `templates/daily_report.md` 양식으로 일일 보고를 씁니다.
- 오늘이 2026-12-15 이후: `templates/final_report.md` 양식으로 종합 연구를 씁니다.
- 저장 폴더: `PRJ_프로젝트/모니터링_Claude/DSN_분석설계/모두의_AI/` (사용자 PC `C:\NETS.co.kr\PRJ_프로젝트\모니터링_Claude\DSN_분석설계\모두의_AI`와 같은 구조)
  - 일일: `Claude_모두의AI_일일조사_YYYYMMDD.md`
  - 종합: `Claude_모두의AI_종합연구_20261215.md`
  - Claude가 만드는 산출 문서 이름은 모두 `Claude_`로 시작합니다.
- 커밋 후 `git push -u origin ccr-76c27eaf-mb6qq6`로 푸시합니다(네트워크 오류 시 최대 4회 재시도). 사용자 PC는 평일 08:50 `tools/sync_modu_ai.bat`로 받아 갑니다.

## 4. 발송
1. **Gmail**: ToolSearch `select:mcp__Gmail__send_message`. 받는 사람은 **세션에 주어진 사용자 본인 이메일 주소(인증된 Gmail 계정 주소) 한 곳만**. 다른 수신자·cc·bcc는 넣지 않습니다. 파일은 첨부하지 않고 본문(plain text)에 전체 보고를 넣습니다. 본문 끝에 `저장소 위치: PRJ_프로젝트/모니터링_Claude/DSN_분석설계/모두의_AI/<파일명> (브랜치 ccr-76c27eaf-mb6qq6)`.
   - 일일 제목: `[Claude.모두의 AI 일일조사] YYYY-MM-DD`
   - 종합 제목: `[Claude.모두의 AI 종합연구] 2026-12-15`
2. **카카오톡**: ToolSearch `select:mcp__PlayMCP__KakaotalkChat-MemoChat`로 '나와의 채팅'에 200자 이내 요약.
   - 일일: `[Claude.모두의 AI] MM/DD 변동 있음|변동 없음 — 핵심 1~2줄. 상세는 Gmail 참조`
   - 종합: `[Claude.모두의 AI] 12/15 종합연구 발송 완료 — 핵심 1줄. 상세는 Gmail 참조`
   - 도구를 불러오지 못하면 사유를 적고 넘어갑니다.
3. 실패한 발송은 세션 마지막 보고에 사유와 함께 적습니다.

## 5. 마무리
- 세션 마지막 메시지에 한국어로 짧게: 변동 요약 2~3줄, 출처 검증 요약, 파일·Gmail·카톡 처리 결과, 사용자가 확인할 항목.
- 진행 메시지와 명령 설명은 모두 한국어로 씁니다.
- 종합 보고를 발송한 날에는 `list_triggers`로 이름이 `모두의 AI 일일조사 (스킬·새 세션)`인 예약 작업을 찾아 `update_trigger(enabled=false)`로 중지하고 보고합니다.

## 스킬 수정 규칙
사용자가 결과를 고치라고 하면 채팅으로만 고치지 말고 **이 폴더의 파일을 고쳐 커밋**합니다. 고친 이유는 `LESSONS.md`에 한 줄로 남깁니다.
