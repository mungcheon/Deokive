# 덕카이브 카카오 로그인과 공개 배포

Flutter Web은 `supabase_flutter`를 초기화한 뒤 `signInWithOAuth(OAuthProvider.kakao)`를 호출합니다. 카카오가 Supabase의 `/auth/v1/callback`으로 인증 코드를 보내면 Supabase가 서버에서 토큰을 교환하고 앱으로 돌려보냅니다. Flutter는 Supabase 세션의 사용자 ID로 계정 기록을 불러옵니다. 카카오 JavaScript SDK 초기화나 Firebase 인증은 이 경로에 포함되지 않습니다.

## 카카오 Developers와 Supabase 설정

1. 카카오 Developers에서 덕카이브 앱의 **제품 설정 → 카카오 로그인 → 일반**을 열고 활성화 상태를 확인합니다.
2. **앱 설정 → 플랫폼 키 → REST API 키**를 엽니다. 이 키에 카카오 로그인 Redirect URI `https://syugcefurxkdsuiakzsa.supabase.co/auth/v1/callback`을 등록하고 카카오 로그인 Client Secret을 활성화합니다.
3. Supabase 프로젝트의 **Authentication → Sign In / Providers → Kakao**에서 Kakao를 켭니다. **Client ID**에는 위 REST API 키를, **Client Secret**에는 같은 키 설정의 카카오 로그인 Client Secret 코드를 넣고 저장합니다. `KOE101`이 뜨면 첫 번째 입력란의 키를 다시 복사해 보세요.
4. 카카오 프로필 닉네임과 사진은 앱 정책에 맞춰 선택 동의로 둡니다. 이메일을 요청하지 않는 경우 Supabase 카카오 설정에서 **Allow users without an email**을 켭니다. 덕카이브 닉네임은 앱에서 등록합니다.
5. Supabase **Authentication → URL Configuration**에서 **Site URL**을 `https://deokive.kro.kr/`로 설정합니다. **Redirect URLs**에는 Site URL과 `http://localhost:8080/`을 넣습니다. 정적 로컬 미리보기도 카카오 로그인에 사용할 경우 `http://127.0.0.1:8765/`을 추가합니다. 로컬과 배포 모두 같은 Supabase 프로젝트를 쓰면 카카오 Developers에 등록할 콜백은 같습니다.

[카카오 오류 코드](https://developers.kakao.com/docs/ko/kakaologin/trouble-shooting) · [Supabase 카카오 설정](https://supabase.com/docs/guides/auth/social-sign-in/auth-kakao) · [Supabase Redirect URLs](https://supabase.com/docs/guides/auth/redirect-urls)

## 로컬 실행

`config.example.json`을 Git에서 제외된 `_local/flutter.json`에 복사합니다. `DEOKIVE_SUPABASE_URL`은 Supabase 프로젝트의 HTTPS URL, `DEOKIVE_SUPABASE_PUBLISHABLE_KEY`는 **Settings → API Keys**의 `sb_publishable_` 키입니다. `DEOKIVE_GOOGLE_MAPS_EMBED_KEY`는 선택 사항이며 사용하는 경우 Maps Embed API와 사이트 리퍼러로 제한합니다. 나머지 기본 설정은 템플릿을 따릅니다.

```powershell
flutter pub get --enforce-lockfile
flutter run -d chrome --web-port=8080 --dart-define-from-file=_local/flutter.json
```

VS Code에서는 **덕카이브 웹 (로컬 Supabase)**를 선택합니다. 앱은 필수 설정이 빠지거나 올바르지 않을 때 해당 환경변수 이름을 표시합니다.

## GitHub Pages 자동 배포

1. Repository의 **Settings → Secrets and variables → Actions → Secrets → New repository secret**에서 `DEOKIVE_SUPABASE_URL`, `DEOKIVE_SUPABASE_PUBLISHABLE_KEY`를 등록합니다. Google 지도를 사용할 경우만 **Variables**에 `DEOKIVE_GOOGLE_MAPS_EMBED_KEY`를 등록합니다.
2. **Settings → Pages → Build and deployment → Source**를 **GitHub Actions**로 선택합니다. Custom domain은 `deokive.kro.kr`을 사용합니다. GitHub가 인증서를 발급하고 HTTPS 검사가 통과하면 **Enforce HTTPS**를 켭니다. 브라우저에서 인증서 이름 오류가 나면 Pages의 도메인 및 DNS 검사부터 확인합니다.
3. GitHub Desktop에서 변경 파일을 확인하고 `main`에 Commit 및 Push합니다. **Actions → Flutter Web Pages 배포**에서 결과를 확인합니다. 수동 재실행도 가능하며, 기존 공개 카탈로그 갱신 작업이 성공한 뒤에도 새 아티팩트를 빌드합니다.

워크플로는 `build/web`과 공개 카탈로그에 필요한 파일만 Pages로 보냅니다. 로컬 캐시, 설정 파일과 Flutter 소스 트리는 사이트에 복사되지 않습니다. Supabase publishable 키와 지도 웹 키는 빌드에서 읽을 수 있으므로 저장소 Secrets를 사용하더라도 공개 클라이언트 설정으로 취급합니다. 카카오 REST API 키와 Client Secret은 Supabase 대시보드에서 관리하고, Supabase `service_role`, DB 비밀번호, 토큰과 관리자 키는 해당 서버나 인증 서비스에서 관리합니다.

[GitHub Actions Secrets](https://docs.github.com/en/actions/how-tos/write-workflows/choose-what-workflows-do/use-secrets) · [Pages 게시 원본 설정](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site) · [Pages HTTPS 설정](https://docs.github.com/en/pages/getting-started-with-github-pages/securing-your-github-pages-site-with-https)
