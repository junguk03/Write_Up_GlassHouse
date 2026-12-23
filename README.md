# GlassHouse

원서 접수 서비스를 직접 만들고, 거기에 취약점을 심어 바꿔 푸는 화이트박스 CTF 구축 프로젝트입니다.
수원대학교 보안 동아리 WriteUp의 4인이 2026년 10월부터 12월까지 진행했고, 12월 21일에 이 문제들로 동아리원 대상 대회(GlassHouse Christmas CTF)를 열었습니다.

## 왜 만들었나

만들어진 문제를 푸는 것만으로는 취약점이 코드의 어디에서 생기는지 보기 어려웠습니다.
그래서 정상 서비스를 먼저 만들고, 검사하는 줄을 빼거나 살짝 바꿔 구멍을 낸 다음, 상대 조가 코드를 읽고 찾게 했습니다.

1. 4인이 Flask로 정상 서비스(초대권 신청 사이트)를 만듭니다.
2. 2인씩 A조와 B조로 나눠 서비스 사본에 취약점을 심습니다.
3. 상대 조 문제를 풀고 라이트업을 씁니다. 매주 반복했습니다.
4. 13문제 중 10문제를 골라 대회를 열었습니다.

## 대회 결과

| 항목 | 내용 |
|---|---|
| 일시 · 장소 | 2026-12-21(월) 14:00 ~ 17:00, IT 213 |
| 참가 | 동아리원 5팀 (2인 1팀) |
| 문제 | 웹 10문제 (Easy 100 · Medium 300 · Hard 500점), 대회 중 Bonus 2문제 추가 |
| 운영 | CTFd, 소스 전체 공개, 팀별 인스턴스 4문제 |
| 점수 | 1위 1,800 · 2위 1,600 · 3위 1,500 · 4위 1,000 · 5위 0 (운영진 조정 후) |

## 문제

| 난이도 | 문제 | 취약점 | 출제 | 해결 팀 (5팀 중) | 풀이 |
|---|---|---|---|---|---|
| Easy | [records](challenges/easy_records) | IDOR | A조 | 4 | [라이트업](challenges/easy_records/solution/solution.md) |
| Easy | [portal](challenges/easy_portal) | 쿠키 위조 | B조 | 4 | [라이트업](challenges/easy_portal/solution/solution.md) |
| Easy | [staff](challenges/easy_staff) | SQL Injection | B조 | 4 | [라이트업](challenges/easy_staff/solution/solution.md) |
| Easy | [gift](challenges/easy_gift) | 경로 조작 | B조 | 4 | [라이트업](challenges/easy_gift/solution/solution.md) |
| Medium | [party-desk](challenges/medium_party-desk) | 비밀번호 재설정 절차 우회 | A조 | 2 | [라이트업](challenges/medium_party-desk/solution/solution.md) |
| Medium | [review](challenges/medium_review) | Mass Assignment | B조 | 2 | [라이트업](challenges/medium_review/solution/solution.md) |
| Medium | [mirror](challenges/medium_mirror) | SSTI | B조 | 4 | [라이트업](challenges/medium_mirror/solution/solution.md) |
| Medium | [deadline](challenges/medium_deadline) | Race Condition | A조 | 3 | [라이트업](challenges/medium_deadline/solution/solution.md) |
| Hard | [ticket](challenges/hard_ticket) | 경로 조작 → 서명 위조 → pickle 역직렬화 | A조 | 1 | [라이트업](challenges/hard_ticket/solution/solution.md) |
| Hard | [santa](challenges/hard_santa) | IDOR → Mass Assignment → SSTI | A조 | 0 | [라이트업](challenges/hard_santa/solution/solution.md) |

대회에 내지 않은 문제는 [challenges/unused/](challenges/unused) 에 있습니다.

## 대회를 열고 알게 된 것

- Easy는 의도대로였습니다. 점수를 낸 4팀이 Easy 4문제를 모두 풀었습니다. 다만 0점으로 끝난 팀이 1팀 있었습니다.
- SSTI(mirror)는 공개된 페이로드가 많아 Medium치고 쉬웠습니다.
- santa는 아무도 못 풀었습니다. Mass Assignment와 SSTI는 각각 다른 문제에서 풀렸지만, 이어 붙이면 훨씬 어려웠습니다.
- 한 팀이 시작 1시간 만에 Hard까지 풀어 대회 중에 Bonus를 추가했습니다. 다음에는 상위 팀용 문제를 더 준비해야 합니다.
- 힌트와 감점 같은 운영 규칙은 대회 전에 정해 공지해야 합니다.

## 문제 직접 풀어 보기

Docker가 필요합니다.

```bash
cd challenges/easy_records/challenge
cp .env.example .env          # 플래그와 비밀값을 넣습니다
docker compose up -d --build  # http://localhost:8001
python3 ../solution/exploit.py http://localhost:8001
```

문제별 포트와 설명은 [challenges/README.md](challenges/README.md) 에 있습니다.
저장소의 플래그 값은 모두 더미입니다.

## 정상 서비스 실행

```bash
cd app
python3 -m venv venv
source venv/bin/activate      # Windows: venv\Scripts\Activate.ps1
pip install -r requirements.txt
python app.py                 # http://localhost:8000
```

로그인 계정은 [팀 개발 가이드](docs/TEAM_GUIDE.md) 명세서 6-4절에 있습니다.

## 구조

```
.
├── app/           취약점 없는 정상 서비스
├── challenges/    CTF 문제. <난이도>_<문제>/ 안에 문제 서버(challenge/)와 풀이(solution/)
├── scripts/       참가자에게 줄 문제 zip 만들기 (make_zips.sh)
└── docs/          팀 가이드 · 규칙 · 제작 절차
```

## 팀

| 이름 | 정상 서비스 담당 | 대회 문제 조 |
|---|---|---|
| 정욱 (팀장) | 공통 레이아웃 · 컴포넌트 · 메인 | A |
| 성원 | 회원가입 · 로그인 · 마이페이지 | A |
| 수하 | 신청서 작성 · 확인서류 첨부 · 당첨자 조회 | B |
| 종성 | 운영진 포털 · 당첨 확정 · 관리자 | B |

`main`, `develop`, `feat/...` 브랜치로 나눠 Pull Request로 협업했습니다.

## 문서와 글

| 자료 | 내용 |
|---|---|
| [팀 개발 가이드](docs/TEAM_GUIDE.md) | 환경 설정, 템플릿 사용법, 약속, 깃 규칙 |
| [CTF 규칙](docs/RULES.md) | 출제 · 풀이 규칙, AI 사용 범위 |
| [문제 제작 · 교환 절차](docs/CTF_WORKFLOW.md) | 문제 만드는 법, 플래그 관리, 라이트업 양식 |
| [프로젝트 소개 글](https://blog.naver.com/jung_uk_/224449794694) | 시작 배경과 운영 방식 |
| [대회 후기](https://blog.naver.com/jung_uk_/224525724454) | 대회 진행, 결과, Bonus 문제 풀이, 느낀 점 |
