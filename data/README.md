# 공개 카탈로그 데이터

- `catalog_public.json` — 공개 카탈로그 원본
- `catalog_public_meta.json` — 데이터 개수와 품질 요약
- `site_status_public.json` — 웹 화면에 표시되는 업데이트 안내
- `intake/` — 공개 스키마와 입력 예제

실제 수집 자료와 근거 파일은 `_local/data/intake/`에 저장하세요. `incoming/`, `processed/`, `rejected/`, `sources/`를 사용하며 이미지와 필드 수정 자료는 각각 `image_updates/`, `field_updates/` 아래에 같은 구조로 보관합니다.

수집 파일은 검증 및 가져오기 미리보기를 먼저 실행하세요. 검수한 데이터만 공개 JSON에 반영하고 Dart 시드를 갱신합니다. 자세한 명령은 [카탈로그 작업 안내](../docs/catalog_pipeline.md)에 있습니다.
