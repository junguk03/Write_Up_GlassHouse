# party-desk

| 난이도 | 점수 | 출제 | 풀이 작성 | 포트 | 해결 팀 | 퍼스트 블러드 |
|---|---|---|---|---|---|---|
| Medium | 300 | A조 | 성원 | 8003 (팀별 인스턴스) | - | - |

## 설명

파티 준비 기간, 운영 사무국에는 비밀번호를 잊었다는 문의가 끊이지 않습니다.
사무국은 아이디와 이메일만 맞으면 비밀번호를 다시 정할 수 있는 기능을 서둘러 붙였고,
신청자 계정은 사고가 나지 않도록 따로 막아 두었다고 안내했습니다.

운영진 포털 첫 화면에는 내부 인증 코드가 걸려 있습니다.

제공 계정: `applicant01 / test1234`

## 파일

| 경로 | 내용 |
|---|---|
| [challenge/](challenge) | 문제 서버 소스. `docker compose up -d --build` 로 실행 |
| [solution/solution.md](solution/solution.md) | 라이트업 |
| [solution/exploit.py](solution/exploit.py) | 익스플로잇. `python3 exploit.py http://<주소>:8003` |
