# staff

| 난이도 | 점수 | 출제 | 풀이 작성 | 포트 | 해결 팀 | 퍼스트 블러드 |
|---|---|---|---|---|---|---|
| Easy | 100 | B조 | 종성 | 8007 | - | - |

## 설명

신청 마감을 앞두고 파티 운영 사무국이 로그인 화면을 급하게 새로 만들었습니다.
이제 신청자와 운영진이 같은 화면에서 로그인합니다.

운영진 포털 첫 화면에는 명단 열람 확인 코드가 걸려 있다고 합니다.
운영진 비밀번호는 사무국 밖으로 나간 적이 한 번도 없습니다.

회원가입으로 신청자 계정을 만들 수 있습니다.

## 파일

| 경로 | 내용 |
|---|---|
| [challenge/](challenge) | 문제 서버 소스. `docker compose up -d --build` 로 실행 |
| [solution/solution.md](solution/solution.md) | 라이트업 |
| [solution/exploit.py](solution/exploit.py) | 익스플로잇. `python3 exploit.py http://<주소>:8007` |
