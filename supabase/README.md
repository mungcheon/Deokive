# 덕이브 무료 계정 백업 설정

Supabase Free 프로젝트 하나로 카카오·Google 로그인과 계정별 백업을 연결합니다. Free에는 프로젝트당 DB 500 MB, 월간 활성 사용자 50,000명, 전송량 5 GB가 포함됩니다. 활동량이 적은 프로젝트는 일시 중지될 수 있습니다. [요금표](https://supabase.com/pricing)

## 1. Supabase에서 프로젝트와 저장소 만들기

1. [Supabase Dashboard](https://supabase.com/dashboard)에 로그인합니다.
2. **New project**를 누릅니다. **Free** 조직을 선택하고 이름은 `Deokive`로 입력합니다. DB 비밀번호는 안전한 곳에 보관합니다.
3. 왼쪽의 **SQL Editor → New query**를 엽니다.
4. [계정 저장 SQL](migrations/20261213000100_account_archives.sql) 전체를 붙여넣고 **Run**을 누릅니다. 성공하면 **Table Editor**에 `account_archives`가 생깁니다.
5. **SQL Editor → New query**에서 [계정 태그 마이그레이션](migrations/20261213000200_account_tags.sql)을 한 번 실행합니다. 기존 가입자는 가입 시각 순으로 태그를 받고, 이후 가입자는 다음 번호를 받습니다. **설정 → 계정 백업**에서 예약 형식을 제외한 사용 가능한 태그로 수정할 수 있습니다.
6. 화면 위쪽의 **Connect**에서 **Project URL**과 **Publishable key**(`sb_publishable_`로 시작)를 복사합니다. 앱에는 이 두 값만 사용합니다. [API 키 안내](https://supabase.com/docs/guides/getting-started/api-keys)

## 2. 로그인 제공자 설정

1. Supabase의 **Authentication → URL Configuration**에서 **Site URL**을 `https://deokive.kro.kr/`로 설정합니다. **Redirect URLs**에 `https://deokive.kro.kr/`와 개발용 `http://localhost:8080/`를 추가합니다. 다른 주소에 배포할 경우 그 주소도 등록합니다. [리디렉션 설정](https://supabase.com/docs/guides/auth/redirect-urls)
2. **Google**은 [Google Auth Platform](https://console.cloud.google.com/auth/clients)에서 웹 애플리케이션 유형의 OAuth 클라이언트를 만듭니다. 승인된 리디렉션 URI에 Supabase 프로젝트의 콜백 주소 `https://<project-ref>.supabase.co/auth/v1/callback`을 등록합니다. Supabase의 **Authentication → Providers → Google**에 Client ID와 Client Secret을 입력하고 활성화합니다. Google 앱이 테스트 상태라면 테스트 계정을 등록해야 합니다. [Google 설정](https://supabase.com/docs/guides/auth/social-sign-in/auth-google)
3. **카카오**는 [Kakao Developers](https://developers.kakao.com/console/app)에서 앱을 만들고 **카카오 로그인 → 사용 설정**을 켭니다. **앱 → 플랫폼 키 → REST API 키**에서 사용할 키를 선택하고 **카카오 로그인 리다이렉트 URI**에 `https://syugcefurxkdsuiakzsa.supabase.co/auth/v1/callback`을 등록합니다. 같은 화면에서 **클라이언트 시크릿**을 켜고 코드를 복사합니다. [카카오 설정](https://developers.kakao.com/docs/ko/kakaologin/prerequisite)
4. **카카오 로그인 → 동의항목**에서 프로필 닉네임과 프로필 사진을 각각 **선택 동의**로 설정합니다. 덕이브 닉네임은 첫 소셜 로그인 직후 직접 입력합니다. 사진이 제공되면 계정 백업 프로필에 표시하고, 제공되지 않으면 기본 프로필 아이콘을 표시합니다. 계정 이메일 항목을 사용할 수 없으면 이메일 동의 없이 진행하고, Supabase의 **Authentication → Providers → Kakao**에서 **Allow users without an email**을 켭니다. 같은 Supabase 화면에서 카카오 REST API 키를 **Client ID**, 카카오 클라이언트 시크릿 코드를 **Client Secret**에 넣고 저장합니다. [Supabase 카카오 설정](https://supabase.com/docs/guides/auth/social-sign-in/auth-kakao)

Supabase에서 Google 로그인이 꺼져 있으면 앱의 Google 버튼을 눌렀을 때 “지금은 지원이 안됩니다” 안내가 표시됩니다.

OAuth 시크릿, DB 비밀번호, 서비스 역할 키는 Flutter 실행 인자나 저장소에 넣지 않습니다.

운영 도메인은 정상적인 HTTPS 인증서가 있어야 계정 백업을 켤 수 있습니다. 개발용 localhost는 HTTP로 테스트할 수 있습니다.

## 3. Flutter Web에서 확인하기

덕이브 프로젝트의 URL과 브라우저용 Publishable key는 기본 설정에 연결돼 있습니다. PowerShell에서 다음 명령으로 개발용 웹 앱을 실행합니다.

```powershell
flutter run -d chrome --web-hostname localhost --web-port 8080
```

앱에서 **설정 → 계정 백업**을 열고 로그인합니다. 첫 기기에서 **이 기기의 데이터를 클라우드에 저장**을 누른 뒤, 다른 기기에서 같은 제공자의 같은 계정으로 로그인하고 **클라우드에서 이 기기로 불러오기**를 누릅니다. 두 버튼은 해당 기기 또는 계정에 저장된 굿즈·폴더·개인 일정의 교체를 확인한 뒤 실행합니다.

운영용 Flutter Web 빌드도 같은 프로젝트에 연결됩니다.

```powershell
flutter build web --release --dart-define=DEOKIVE_STATIC_SITE=true
```

별도 개발 프로젝트를 사용하려면 실행 또는 빌드 명령에 `--dart-define=DEOKIVE_SUPABASE_URL=<Project URL>`과 `--dart-define=DEOKIVE_SUPABASE_PUBLISHABLE_KEY=<Publishable key>`를 함께 전달합니다.

## 무료 계정 한도

계정당 클라우드 백업 1개, 최대 256 KiB입니다. 서버에서 계산한 JSON 크기가 한도를 넘으면 HTTP 413으로 저장을 거부하고 앱에서 **무료 저장 한도를 모두 사용했어요**라고 안내합니다. 기존 클라우드 백업과 기기 데이터는 유지됩니다. 직접 첨부한 사진 원본은 기기에 저장되고, 카탈로그 이미지 주소는 계정 백업에 포함됩니다. 동시에 저장하는 경우 최신 버전이 바뀌었다는 안내를 표시합니다.
