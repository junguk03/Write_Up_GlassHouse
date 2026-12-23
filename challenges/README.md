# 문제 모음

GlassHouse Christmas CTF (2026년 12월 21일) 에 낸 웹 10문제입니다. 폴더 이름은 `<난이도>_<문제 이름>` 입니다.

```
challenges/<난이도>_<문제>/
├── README.md          문제 설명, 점수, 출제, 해결 팀 수
├── challenge/         문제 서버 소스. docker compose up -d --build 로 실행
└── solution/
    ├── solution.md    라이트업
    ├── exploit.py     익스플로잇
    └── images/        캡처 (있으면)
```

## 문제 목록

해결 팀 수는 참가 5팀 중 문제를 푼 팀의 수입니다.

| 난이도 | 문제 | 점수 | 출제 | 포트 | 해결 팀 | 풀이 |
|---|---|---|---|---|---|---|
| Easy | [records](easy_records) | 100 | A조 | 8001 | 4 | [solution.md](easy_records/solution/solution.md) · [exploit.py](easy_records/solution/exploit.py) |
| Easy | [portal](easy_portal) | 100 | B조 | 8002 | 4 | [solution.md](easy_portal/solution/solution.md) · [exploit.py](easy_portal/solution/exploit.py) |
| Easy | [staff](easy_staff) | 100 | B조 | 8007 | 4 | [solution.md](easy_staff/solution/solution.md) · [exploit.py](easy_staff/solution/exploit.py) |
| Easy | [gift](easy_gift) | 100 | B조 | 8008 | 4 | [solution.md](easy_gift/solution/solution.md) · [exploit.py](easy_gift/solution/exploit.py) |
| Medium | [party-desk](medium_party-desk) | 300 | A조 | 8003 | 2 | [solution.md](medium_party-desk/solution/solution.md) · [exploit.py](medium_party-desk/solution/exploit.py) |
| Medium | [review](medium_review) | 300 | B조 | 8004 | 2 | [solution.md](medium_review/solution/solution.md) · [exploit.py](medium_review/solution/exploit.py) |
| Medium | [mirror](medium_mirror) | 300 | B조 | 8006 | 4 | [solution.md](medium_mirror/solution/solution.md) · [exploit.py](medium_mirror/solution/exploit.py) |
| Medium | [deadline](medium_deadline) | 300 | A조 | 8005 | 3 | [solution.md](medium_deadline/solution/solution.md) · [exploit.py](medium_deadline/solution/exploit.py) |
| Hard | [ticket](hard_ticket) | 500 | A조 | 8009 | 1 | [solution.md](hard_ticket/solution/solution.md) · [exploit.py](hard_ticket/solution/exploit.py) |
| Hard | [santa](hard_santa) | 500 | A조 | 8010 | 0 | [solution.md](hard_santa/solution/solution.md) · [exploit.py](hard_santa/solution/exploit.py) |

party-desk, mirror, ticket, santa 는 대회 때 팀마다 인스턴스를 따로 띄웠습니다.

대회에 쓰지 않은 문제는 [unused/](unused) 에 있습니다.

## 직접 풀어 보기

```sh
cd challenges/easy_records/challenge
cp .env.example .env          # 플래그와 비밀값을 넣습니다
docker compose up -d --build  # http://localhost:8001
python3 ../solution/exploit.py http://localhost:8001
```
