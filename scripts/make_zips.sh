#!/bin/sh
# 참가자에게 나눠 줄 문제 zip 을 dist/ 에 만듭니다.
#
#   ./scripts/make_zips.sh
#
# 깃이 관리하는 파일만 넣습니다. .env, 서명 키, vault/, 플래그 파일은 .gitignore 에 있어서 들어가지 않습니다.
# 운영진만 쓰는 teams.sh 는 뺍니다. 풀이(solution/)는 challenge/ 밖이라 들어가지 않습니다.
set -e
cd "$(dirname "$0")/.."
mkdir -p dist
rm -f dist/chal-*.zip

pack() {
  dir=$1
  port=$2
  out="$PWD/dist/chal-$port.zip"
  (cd challenges && git ls-files -- "$dir/challenge" ":(exclude)$dir/challenge/teams.sh" | zip -q -X "$out" -@)
  echo "dist/chal-$port.zip  <-  challenges/$dir/challenge"
}

pack easy_records       8001
pack easy_portal        8002
pack medium_party-desk  8003
pack medium_review      8004
pack medium_deadline    8005
pack medium_mirror      8006
pack easy_staff         8007
pack easy_gift          8008
pack hard_ticket        8009
pack hard_santa         8010
