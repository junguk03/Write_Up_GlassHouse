# review

| 난이도 | 점수 | 출제 | 풀이 작성 | 포트 | 해결 팀 | 퍼스트 블러드 |
|---|---|---|---|---|---|---|
| Medium | 300 | B조 | 수하 | 8004 | - | - |

## 설명

올해 크리스마스 파티에 꼭 가고 싶은 사람이 있습니다.
회원가입을 하고 정성껏 신청서를 냈지만, 돌아온 결과는 미당첨이었습니다.

당첨된 신청자에게만 당첨 인증 코드가 발급됩니다.

회원가입으로 계정을 만든 뒤 시작합니다.

## 파일

| 경로 | 내용 |
|---|---|
| [challenge/](challenge) | 문제 서버 소스. `docker compose up -d --build` 로 실행 |
| [solution/solution.md](solution/solution.md) | 라이트업 |
| [solution/exploit.py](solution/exploit.py) | 익스플로잇. `python3 exploit.py http://<주소>:8004` |
