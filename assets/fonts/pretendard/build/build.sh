#!/bin/sh
# Pretendard v1.3.9 variable → 서브셋 woff2 (마리아 문서 레이어 임베드용)
# 원본: https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/packages/pretendard/dist/web/variable/woff2/PretendardVariable.woff2
#   = build/PretendardVariable.woff2 (name "Version 1.309", SHA-256 9599f12fd42fc0bce1cd50b47a0c022e108d7aa64dd0d1bb0ed44f3282d900b4)
# 라이선스 OFL 1.1 = build/LICENSE.txt. 서브셋은 Modified Version 이라 예약 글꼴명 'Pretendard' 를 쓸 수 없다 → rename.py 로 'Maria Doc Sans'.
# 도구: fonttools 4.64.0 · brotli 1.2.0 — assets/fonts/pretendard/ 에서
#   python3 -m venv build/.venv && build/.venv/bin/pip install 'fonttools==4.64.0' 'brotli==1.2.0'
# 실행: assets/fonts/pretendard/ 에서 PYFT_PYTHON=build/.venv/bin/python sh build/build.sh
#   (PYFT_PYTHON 의 상대 경로는 아래 cd 뒤 = assets/fonts/pretendard/ 기준으로 풀린다)
# 재현성: 같은 입력·도구면 글자 집합(cmap)은 같지만 byte 는 같지 않다 — head 표 modified·checkSumAdjustment 가
#   빌드 시각으로 바뀐다(2026-12-12 실측). 재빌드 확인은 byte 가 아니라 cmap·글리프 대조로 한다.
set -e; cd "$(dirname "$0")/.."
PY="${PYFT_PYTHON:-python3}"
"$PY" -m fontTools.subset build/PretendardVariable.woff2 \
  --unicodes-file=unicodes.txt --flavor=woff2 --layout-features='*' \
  --name-IDs='*' --notdef-outline --output-file=build/_subset-tmp.woff2
"$PY" build/rename.py build/_subset-tmp.woff2 maria-doc-sans-subset.woff2 && rm -f build/_subset-tmp.woff2
shasum -a 256 maria-doc-sans-subset.woff2
