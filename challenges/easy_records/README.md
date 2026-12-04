# records

| 난이도 | 점수 | 출제 | 풀이 작성 | 포트 | 해결 팀 | 퍼스트 블러드 |
|---|---|---|---|---|---|---|
| Easy | 100 | A조 | 수하 | 8001 | - | - |

## 설명

크리스마스 파티 초대권 신청 시스템에서는 내가 낸 신청서만 다시 볼 수 있습니다.
그런데 신청 마감 직전, 정체를 알 수 없는 신청자의 신청서 한 장이 들어왔다는 소문이 돕니다.
그 신청서에 무엇이 적혀 있는지 확인해 주십시오.

회원가입으로 계정을 만든 뒤 시작합니다.

## 파일

| 경로 | 내용 |
|---|---|
| [challenge/](challenge) | 문제 서버 소스. `docker compose up -d --build` 로 실행 |
| [solution/solution.md](solution/solution.md) | 라이트업 |
| [solution/exploit.py](solution/exploit.py) | 익스플로잇. `python3 exploit.py http://<주소>:8001` |
