# ✍️ 맞춤법 챌린지

헷갈리는 한국어 맞춤법 100문제 중 10문제가 랜덤으로 나오는 퀴즈. 점수, 개인 기록, 공용 랭킹(Supabase) 포함.

## 파일 구성
- `index.html` — 퀴즈 본체 (문제 100개 포함)
- `config.js` — Supabase 접속 값 (여기만 수정)
- `supabase.sql` — 랭킹 테이블/보안 정책 생성 SQL
- `.github/workflows/pages.yml` — main에 푸시하면 GitHub Pages로 자동 배포

## 1. Supabase 준비 (공용 랭킹, 무료)
1. https://supabase.com 에서 프로젝트 생성
2. **SQL Editor**에 `supabase.sql` 내용을 붙여넣고 **Run**
3. **Project Settings → API**에서 *Project URL*과 *anon(또는 publishable) key*를 복사
4. `config.js`에 두 값을 붙여넣기

> `service_role` 키는 절대 넣지 마세요. anon 키는 공개돼도 되지만, 그래서 `supabase.sql`의 RLS 정책(읽기·추가만 허용)이 꼭 필요합니다.

## 2. GitHub에 올리기
```bash
git init && git add . && git commit -m "맞춤법 챌린지"
git branch -M main
git remote add origin https://github.com/<내계정>/<저장소이름>.git
git push -u origin main
```

## 3. GitHub Pages 켜기
저장소 **Settings → Pages → Source: GitHub Actions** 선택.
푸시하면 Actions가 돌고 `https://<내계정>.github.io/<저장소이름>/` 에서 열립니다.

## 알아둘 점
- 점수 계산이 브라우저에서 이뤄지기 때문에, 개발자도구를 아는 사람은 가짜 점수를 올릴 수 있어요. 친구들끼리 재미로 쓰는 용도로 적합합니다. 엄격한 랭킹이 필요하면 Supabase Edge Function으로 서버 검증을 추가해야 해요.
- 질문·문제 추가는 `index.html`의 `RAW` 목록에 `정답|오답|해설` 한 줄을 추가하면 됩니다.
