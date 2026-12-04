# mirror

| 난이도 | 점수 | 출제 | 풀이 작성 | 포트 | 해결 팀 | 퍼스트 블러드 |
|---|---|---|---|---|---|---|
| Medium | 300 | B조 | 종성 | 8006 (팀별 인스턴스) | - | - |

## 설명

신청 사연을 쓰다가 줄바꿈이 깨졌다는 민원이 이어지자, 운영 사무국은 신청서 작성 화면에
미리보기 버튼을 달았습니다. 제출하기 전에 내 사연이 어떻게 보일지 바로 확인할 수 있습니다.

사무국 전산 담당자는 중요한 값을 파일로 남기지 않고, 서버가 켜질 때만 건네받아 쓴다고 합니다.

회원가입으로 계정을 만든 뒤 시작합니다.

## 파일

| 경로 | 내용 |
|---|---|
| [challenge/](challenge) | 문제 서버 소스. `docker compose up -d --build` 로 실행 |
| [solution/solution.md](solution/solution.md) | 라이트업 |
| [solution/exploit.py](solution/exploit.py) | 익스플로잇. `python3 exploit.py http://<주소>:8006` |
