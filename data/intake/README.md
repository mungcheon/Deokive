# 수집 자료 입력 형식

이 폴더에는 공개 가능한 스키마와 예제가 있습니다. 실제 수집 파일은 `_local/data/intake/`에서 관리합니다.

| 종류 | 공개 스키마 | 비공개 수집 폴더 |
| --- | --- | --- |
| 새 굿즈 | `agent_goods_intake.schema.json` | `_local/data/intake/incoming/` |
| 이미지 | `image_updates/agent_catalog_image_update.schema.json` | `_local/data/intake/image_updates/incoming/` |
| 출시일·가격 등 필드 | `field_updates/agent_catalog_field_update.schema.json` | `_local/data/intake/field_updates/incoming/` |

해당 `templates/`의 예제를 복사해 실제 수집 폴더에서 작성하세요. 파일명은 `수집도구-YYYYMMDD-주제.json` 형식의 영문 소문자·숫자 조합을 사용합니다. 상품 출처와 이미지 사용 조건을 확인하고, 확정한 항목에만 `confirmed`를 사용하세요.

검수한 원본은 가져오기 도구로 처리하면 같은 종류의 비공개 `processed/`로 이동합니다. 반려 항목은 `rejected/`, 캠페인 출처 목록은 `sources/`에 보관합니다. [카탈로그 작업 안내](../../docs/catalog_pipeline.md)
