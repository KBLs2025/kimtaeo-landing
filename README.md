# 김태오 랜딩페이지

이름과 방명록이 있는 한 장짜리 정적 페이지입니다.

- 사이트: https://kimtaeo-landing.vercel.app
- `index.html` — 페이지 전체 (빌드 과정 없음)
- `supabase/migrations/` — 방명록 테이블과 RLS 정책
- 호스팅: Vercel (`main`에 푸시하면 자동 배포), 데이터: Supabase

방명록은 누구나 읽고 쓸 수 있으며, 수정과 삭제는 Supabase 대시보드에서만 가능합니다.
