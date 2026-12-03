-- 제이이노텍 홈페이지 문의 테이블
-- Supabase 대시보드 > SQL Editor 에 붙여넣고 Run 하세요.

create table if not exists public.inquiries (
  id          bigint generated always as identity primary key,
  created_at  timestamptz not null default now(),
  name        text not null check (char_length(name) between 1 and 100),
  company     text check (char_length(company) <= 100),
  email       text not null check (char_length(email) between 3 and 200),
  phone       text check (char_length(phone) <= 50),
  category    text check (char_length(category) <= 50),
  message     text not null check (char_length(message) between 1 and 5000)
);

-- RLS: 방문자(anon)는 문의 "등록"만 가능, 조회/수정/삭제는 불가
alter table public.inquiries enable row level security;

drop policy if exists "anyone can submit inquiry" on public.inquiries;
create policy "anyone can submit inquiry"
  on public.inquiries
  for insert
  to anon, authenticated
  with check (true);

-- 테이블 권한: 방문자에게 INSERT 권한만 부여 (SELECT/UPDATE/DELETE 는 주지 않음)
grant insert on public.inquiries to anon, authenticated;

-- 접수된 문의는 대시보드 Table Editor > inquiries 에서 확인하세요.
