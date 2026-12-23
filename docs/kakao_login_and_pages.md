# 덕카이브 카카오 로그인과 공개 배포

기본 실행과 GitHub Pages 배포는 Supabase 없이 기기 모드로 작동합니다. 첫 화면의 기기 시작 버튼을 누르면 해당 브라우저에 개인 자료를 저장합니다. 다른 기기로 이동하려면 **설정 → 백업 및 기기 이동**에서 파일을 저장하거나 공유하고, 받는 기기에서 불러오세요.

계정 로그인을 선택해 켠 경우 Flutter Web은 Supabase를 통해 카카오 OAuth를 시작합니다. 카카오는 Supabase의 `/auth/v1/callback`으로 인증 코드를 전달하고, Supabase가 서버에서 토큰을 교환합니다. 앱은 세션의 사용자 ID로 계정 프로필을 불러옵니다. 개인 기록은 기기에 저장합니다.

## 카카오 Developers와 Supabase 설정

1. 카카오 Developers에서 덕카이브 앱의 **제품 설정 → 카카오 로그인 → 일반**을 열고 활성화 상태를 확인합니다.
2. **앱 설정 → 플랫폼 키 → REST API 키**를 엽니다. 이 키에 카카오 로그인 Redirect URI `https://syugcefurxkdsuiakzsa.supabase.co/auth/v1/callback`을 등록하고 카카오 로그인 Client Secret을 활성화합니다.
3. Supabase 프로젝트의 **Authentication → Sign In / Providers → Kakao**에서 Kakao를 켭니다. **Client ID**에는 위 REST API 키를, **Client Secret**에는 같은 키 설정의 카카오 로그인 Client Secret 코드를 넣고 저장합니다. `KOE101`이 뜨면 첫 번째 입력란의 키를 다시 복사해 보세요.
4. 카카오 프로필 닉네임과 사진은 앱 정책에 맞춰 선택 동의로 둡니다. 이메일을 요청하지 않는 경우 Supabase 카카오 설정에서 **Allow users without an email**을 켭니다. 덕카이브 닉네임은 앱에서 등록합니다.
5. Supabase **Authentication → URL Configuration**에서 **Site URL**을 `https://deokive.kro.kr/`로 설정합니다. **Redirect URLs**에는 Site URL과 `http://localhost:8080/`을 넣습니다. 정적 로컬 미리보기도 카카오 로그인에 사용할 경우 `http://127.0.0.1:8765/`을 추가합니다. 로컬과 배포 모두 같은 Supabase 프로젝트를 쓰면 카카오 Developers에 등록할 콜백은 같습니다.

[카카오 오류 코드](https://developers.kakao.com/docs/ko/kakaologin/trouble-shooting) · [Supabase 카카오 설정](https://supabase.com/docs/guides/auth/social-sign-in/auth-kakao) · [Supabase Redirect URLs](https://supabase.com/docs/guides/auth/redirect-urls)

## 로컬 실행

```powershell
flutter pub get --enforce-lockfile
flutter run -d chrome --web-port=8080 --dart-define=DEOKIVE_STATIC_SITE=true
```

VS Code의 **덕카이브 웹 (기기 모드)**도 같은 설정으로 실행됩니다.

계정 로그인을 테스트하려면 `config.example.json`을 Git에서 제외된 `_local/flutter.json`에 복사하고 `DEOKIVE_ACCOUNT_SIGN_IN`을 `true`로 바꿉니다. `DEOKIVE_SUPABASE_URL`에는 Supabase 프로젝트의 HTTPS URL을, `DEOKIVE_SUPABASE_PUBLISHABLE_KEY`에는 Supabase **Settings → API Keys**에 나온 `sb_publishable_` 키를 입력합니다. `DEOKIVE_GOOGLE_MAPS_EMBED_KEY`를 사용한다면 Maps Embed API와 사이트 리퍼러로 제한합니다.

```powershell
flutter run -d chrome --web-port=8080 --dart-define-from-file=_local/flutter.json
```

VS Code에서는 **덕카이브 웹 (로컬 Supabase)**를 선택하면 설정 파일을 읽습니다. 필수 설정이 없거나 SDK 초기화에 실패하면 기기 모드로 시작합니다.

## GitHub Pages 자동 배포

1. 기기 모드는 Supabase 설정 없이 배포됩니다. 저장소에 `DEOKIVE_ACCOUNT_SIGN_IN=true`가 이미 있다면 **Settings → Secrets and variables → Actions → Variables**에서 `false`로 바꾸면 기기 모드를 선택할 수 있습니다.
2. 계정 로그인도 제공하려면 위 **Variables**에서 `DEOKIVE_ACCOUNT_SIGN_IN`을 `true`로 설정하고, **Secrets → New repository secret**에서 `DEOKIVE_SUPABASE_URL`, `DEOKIVE_SUPABASE_PUBLISHABLE_KEY`를 등록합니다. 두 공개 클라이언트 값은 **Variables**에도 등록할 수 있으며 같은 이름의 Secret을 먼저 사용합니다. 값이 비어 있거나 형식이 맞지 않으면 Actions가 변수 이름을 경고로 표시한 뒤 기기 모드로 빌드합니다.
3. **Settings → Pages → Build and deployment → Source**를 **GitHub Actions**로 선택합니다. Custom domain은 `deokive.kro.kr`을 사용합니다. GitHub가 인증서를 발급하고 HTTPS 검사가 통과하면 **Enforce HTTPS**를 켭니다. 브라우저에서 인증서 이름 오류가 나면 Pages의 도메인 및 DNS 검사부터 확인합니다.
4. GitHub Desktop에서 변경 파일을 확인하고 `main`에 Commit 및 Push합니다. **Actions → Flutter Web Pages 배포**에서 결과를 확인합니다. 수동 재실행도 가능하며, 기존 공개 카탈로그 갱신 작업이 성공한 뒤에도 새 아티팩트를 빌드합니다.

워크플로는 `build/web`과 공개 카탈로그에 필요한 파일만 Pages로 보냅니다. 로컬 캐시, 설정 파일과 Flutter 소스 트리는 사이트에 복사되지 않습니다. Supabase publishable 키와 지도 웹 키는 빌드에서 읽을 수 있으므로 저장소 Secrets를 사용하더라도 공개 클라이언트 설정으로 취급합니다. 카카오 REST API 키와 Client Secret은 Supabase 대시보드에서 관리하고, Supabase `service_role`, DB 비밀번호, 토큰과 관리자 키는 해당 서버나 인증 서비스에서 관리합니다.

[GitHub Actions Secrets](https://docs.github.com/en/actions/how-tos/write-workflows/choose-what-workflows-do/use-secrets) · [Pages 게시 원본 설정](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site) · [Pages HTTPS 설정](https://docs.github.com/en/pages/getting-started-with-github-pages/securing-your-github-pages-site-with-https)
