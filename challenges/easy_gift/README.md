# gift

| 난이도 | 점수 | 출제 | 풀이 작성 | 포트 | 해결 팀 | 퍼스트 블러드 |
|---|---|---|---|---|---|---|
| Easy | 100 | B조 | 종성 | 8008 | - | - |

## 설명

파티 초대권 신청 시스템에 신청자용 안내 자료 보관함이 열렸습니다.
`/download` 로 보관함에 올라온 안내 파일을 내려받을 수 있습니다.

보관함에 공개된 안내 자료 말고, 서버가 보관함 바깥에 따로 두는 파일이 하나 있습니다.
그 파일의 내용을 찾아내십시오.

로그인 없이 접근할 수 있습니다.

## 파일

| 경로 | 내용 |
|---|---|
| [challenge/](challenge) | 문제 서버 소스. `docker compose up -d --build` 로 실행 |
| [solution/solution.md](solution/solution.md) | 라이트업 |
| [solution/exploit.py](solution/exploit.py) | 익스플로잇. `python3 exploit.py http://<주소>:8008` |
