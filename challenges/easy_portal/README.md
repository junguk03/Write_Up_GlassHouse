# portal

| 난이도 | 점수 | 출제 | 풀이 작성 | 포트 | 해결 팀 | 퍼스트 블러드 |
|---|---|---|---|---|---|---|
| Easy | 100 | B조 | 수하 | 8002 | - | - |

## 설명

크리스마스 파티 초대권 신청이 시작되었습니다. 파티 운영진만 들어갈 수 있는 포털이 따로 있고,
그 안에는 신청자에게 보여서는 안 되는 내부 코드가 적혀 있다고 합니다.

평범한 신청자 계정으로 로그인한 뒤, 운영진 포털(`/admin`)에 들어가 보십시오.

회원가입으로 계정을 만든 뒤 시작합니다.

## 파일

| 경로 | 내용 |
|---|---|
| [challenge/](challenge) | 문제 서버 소스. `docker compose up -d --build` 로 실행 |
| [solution/solution.md](solution/solution.md) | 라이트업 |
| [solution/exploit.py](solution/exploit.py) | 익스플로잇. `python3 exploit.py http://<주소>:8002` |
