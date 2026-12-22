# Supabase 계정 저장 설정

첫 화면에서 카카오 또는 Google로 로그인하면 Supabase 사용자 UUID로 계정의 닉네임, 태그, 프로필 사진, 아바타와 꾸미기 설정을 자동으로 불러옵니다. 개인 기록은 기기의 계정별 저장소를 사용합니다. 다른 기기로 내역을 옮기려면 **설정 → 계정**에서 백업을 저장하고 새 기기에서 백업을 불러오세요. 이전 형식의 백업도 불러올 수 있습니다.

1. Supabase SQL Editor에서 [계정 저장 SQL](migrations/20261213000100_account_archives.sql)과 [태그 SQL](migrations/20261213000200_account_tags.sql)을 순서대로 실행합니다. 기존에 적용했다면 같은 프로젝트의 테이블과 함수를 사용합니다.
2. **Authentication → Providers**에서 카카오와 Google을 설정합니다. 각 제공자의 콘솔에는 Supabase 프로젝트가 표시하는 콜백 URI를 등록합니다.
3. **Authentication → URL Configuration**에서 실제 배포 주소를 Site URL로 지정하고, 로컬 테스트를 할 개발 주소도 Redirect URLs에 등록합니다. 예를 들어 이 작업 폴더의 로컬 미리보기 주소는 `http://127.0.0.1:8765/`입니다.
4. Flutter에는 Supabase 프로젝트 URL과 publishable 키를 사용합니다. OAuth Client Secret과 서비스 역할 키는 클라이언트 설정과 Git에 넣지 않습니다.

계정별 클라우드 저장 한도는 256 KiB입니다. 한도를 초과하거나 저장 충돌이 발생하면 기기의 내역과 이전 백업을 보존합니다. 기기의 백업 불러오기는 현재 기기의 내역을 교체하므로 앱에서 실행 전에 확인합니다.

로그인 없이 브라우저에만 저장했던 예전 기록은 그 브라우저에 남아 있으며, 계정에 자동 병합되지 않습니다.
