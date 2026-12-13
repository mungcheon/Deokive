# 덕카이브 (Duckchive)

덕질 기록과 캐릭터 굿즈를 정리하는 Flutter 웹 앱입니다. 굿즈를 폴더로 관리하고, 홈 전시대에 최애 굿즈를 골라 진열할 수 있습니다.

- **홈** — 아바타, 프로필 스킨, 굿즈 전시대, 공유용 프로필 이미지
- **굿즈 창고** — 보유 굿즈와 위시리스트, 공개 굿즈 DB 검색, 수집 통계
- **토벌** — 일정 캘린더와 대한민국·일본·중국의 덕질 장소 지도
- **정보** — 출처를 확인한 덕질 소식, 하트와 글 저장
- **가계부** — 덕질 지출 기록과 통계

## 시작하기

Flutter SDK와 Chrome을 설치하고 저장소 폴더에서 실행합니다. 로컬에서 카탈로그 관리 도구를 사용할 때는 Python 3.12도 설치합니다.

```powershell
flutter pub get
flutter run -d chrome
```

웹 배포 파일을 만들려면 다음 명령을 실행합니다. 커스텀 도메인의 루트에서 서비스할 때는 `--base-href /`를, 저장소 경로에서 서비스할 때는 실제 경로(예: `/Deokive/`)를 사용합니다.

```powershell
flutter build web --release --base-href / --dart-define=DEOKIVE_STATIC_SITE=true
```

## 폴더와 공개 범위

| 경로 | 내용 |
| --- | --- |
| `lib/` | Flutter 앱 소스, 번역, 로고, 앱에 포함되는 카탈로그 |
| `web/` | 웹 진입점, 서비스 워커, 아이콘, 커스텀 도메인 설정 |
| `assets/` | 아바타·폰트·카탈로그 이미지와 검수한 정보글 |
| `data/` | 공개 카탈로그, 갱신 상태, 수집 스키마와 예제 |
| `supabase/` | 계정 백업·태그 마이그레이션과 [설치 안내](supabase/README.md) |
| `tools/`, `test/` | 카탈로그 관리 도구와 테스트 |
| `_local/` | **Git 제외.** 설정, 수집 원본, 내부 시안, 이전 파일과 로그 보관 |
| `server/`, `build/` | 각각 로컬 카탈로그 검사 결과와 Flutter 빌드 산출물 |


## 공개 카탈로그와 정보글 업데이트

수집 원본은 `_local/data/intake/`에서 관리합니다. 검수 전 원본은 이 폴더의 `incoming/`에 넣고, 스키마와 샘플은 `data/intake/`의 공개 파일을 참고하세요.

```powershell
python -X utf8 tools/validate_agent_goods_intake.py _local/data/intake/incoming
python -X utf8 tools/import_agent_goods_intake.py _local/data/intake/incoming
```

가져오기 결과를 검토한 뒤 두 번째 명령에 `--write`를 추가해 공개 카탈로그에 반영합니다. 이미지·필드 수정 절차는 [카탈로그 작업 안내](docs/catalog_pipeline.md)를 참고하세요.

공개 원본은 `data/catalog_public.json`입니다. 앱이 읽는 Dart 파일은 다음 명령으로 갱신합니다.

```powershell
python -X utf8 tools/generate_seed_catalog_dart.py --input data/catalog_public.json --output lib/data/catalog/seed_catalog.dart
```

GitHub Actions의 **공개 굿즈 카탈로그 갱신**은 승인된 공개 카탈로그만 검사·갱신합니다. 같은 정보글을 수정할 때는 `assets/info_posts.json`에서 기존 `id`를 유지하고, 출처 URL과 공개 가능한 본문을 확인한 뒤 웹 빌드를 갱신합니다.

## GitHub Desktop과 Pages

기존 Pages가 저장소 루트에서 서비스되는 경우 루트 진입점, Flutter 부트스트랩, 스크립트와 에셋이 함께 있어야 합니다. `404.html`, `catalog.html`, `Deokive/index.html`과 `data/site_status_public.json`도 기존 경로에서 사용합니다. Pages 배포 방식을 바꿀 때는 이 파일을 새 배포물에 포함한 뒤 접속을 확인하세요.

GitHub Desktop에서 **변경 사항(Changes)**을 열어 앱 코드와 검수된 공개 데이터만 포함됐는지 확인합니다. 공개 카탈로그에 추가한 이미지·텍스트는 재배포 조건도 확인하세요. 이후 **Commit → Push** 순서로 반영합니다.
