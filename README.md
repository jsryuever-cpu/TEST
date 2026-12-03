# 제이이노텍 홈페이지

㈜제이이노텍(J-INNOTECH) 한 페이지 회사 홈페이지입니다.

- `index.html` — 홈페이지 (회사소개, 사업분야, 3D 플랫폼, 요소기술, 인증, 온라인 문의)
- `supabase/inquiries.sql` — 온라인 문의를 저장하는 Supabase 테이블 및 권한 설정

## 온라인 문의
문의 폼은 Supabase `inquiries` 테이블에 저장됩니다. 페이지에 들어 있는 키는 브라우저 공개용(publishable) 키이며,
방문자는 RLS 정책에 따라 문의 등록만 할 수 있습니다. 접수된 문의는 Supabase 대시보드 Table Editor에서 확인합니다.
