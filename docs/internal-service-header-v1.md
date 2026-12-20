# 사내 서비스 공통 헤더 v1

마리아의료재단 사내 웹 서비스가 공유하는 헤더 패턴. 신규 앱은 정본(`@maria/app-header`)을 maria-ui 저장소에서 직접 복사해 설치하고(§4 머리), 이 문서는 그 시각 규칙을 읽는 데 쓴다.

정본 구현 = maria-ui 레지스트리 `@maria/app-header-shell`(본체) · `@maria/app-header`(Clerk 감싸개) — §4 머리 인용. 처음 추출한 앱 = **popo-studio** ([popo-studio.maria-baby.com](https://popo-studio.maria-baby.com)) · claim(2026-08-22 서비스 폐기 — §6 의 claim 사례는 기록으로 남긴 것이다).

---

## 1. 목적

- 모든 사내 서비스가 같은 시각 인상을 갖도록 한다.
- 사용자(직원)가 사내 도구를 옮겨다닐 때 인지 부담을 줄인다.
- 새 앱이 합류할 때 디자인 결정을 다시 하지 않도록 한다.

## 2. 시각 사양

| 항목 | 값 | 토큰 |
|---|---|---|
| 헤더 배경 | `#1E3131` | `bg-maria-green` |
| 헤더 텍스트 (강조) | 아이보리 `#F4EEED` | `text-text-on-dark` |
| 헤더 텍스트 (보조) | `#A8BABA` | `text-maria-green-300` |
| 활성 탭 배경 | 아이보리 `#F4EEED` | `bg-text-on-dark` |
| 활성 탭 글자 | `#1E3131` | `text-maria-green` |
| 활성 탭 표시(비시각) | 현재 위치 노출 | `aria-current="page"` (비활성은 속성 없음) — **1차 탭뿐 아니라 현재 페이지를 가리키는 모든 헤더 링크** |
| 좌우 패딩 | 24px | `px-6` |
| 상하 패딩 | 16px (1024px 이상) · 위 16 / 아래 8 (1024px 미만·메뉴 있을 때) | `py-4` · `pt-4 pb-2 lg:pb-4` (v1.10) |
| 줄 간격 (1024px 미만) | 8px — 첫 줄(브랜드·우측)과 둘째 줄(메뉴) 사이 | `gap-y-2` (v1.10) |
| 좌측 영역 gap | 16px | `gap-x-4` (구분선 양옆 균형 — 2026-07-31 이전엔 `gap-6` · v1.10 부터 브랜드·구분선·메뉴·우측이 한 줄바꿈 컨테이너의 형제라 `gap-x-4` 하나로 같은 간격을 낸다) |
| 브랜드 내부 gap | 10px | `gap-2.5` (워드마크↔서비스명) |
| 우측 영역 gap | 12px | `gap-3` (2026-06-05 claim 수렴에서 4→3, 이때 표 갱신을 빠뜨려 문서만 `gap-4`로 남아 있었다 — 2026-07-31 정정) |
| 인쇄 시 | 숨김 | `print:hidden` |
| 탭 넘침 처리 | 가로 스크롤 + 가장자리 스크롤 그림자 | `overflow-x-auto` + local/scroll 그라데이션 (§4 nav 참조) |
| 좁은 화면 배치 (v1.10) | 1024px 미만 = 메뉴가 머리글 둘째 줄(화면 폭 전체 띠) | 줄 `flex-wrap lg:flex-nowrap` · nav `order-last basis-full grow -mx-6 px-6 lg:order-none lg:basis-auto lg:grow-0 lg:mx-0 lg:px-0` — `grow` 가 있어야 음수 여백만큼 띠가 실제로 넓어져 화면 양 끝에 닿는다 |
| 활성 탭 자동 노출 | 넘칠 때 현재 탭을 보이는 자리로 | nav 컨테이너 `scrollLeft` 조정 (경로 변경마다, §4 useEffect) |
| 키보드 포커스 따라가기 (v1.10) | Tab 으로 간 탭을 보이는 자리로 | nav `onFocus` — `:focus-visible` 일 때만 같은 `scrollLeft` 계산 (§4 `revealFocusedTab`) |
| 스크롤 동작 | 상단 고정 | `sticky top-0 z-40` |
| 브랜드 | 워드마크 + 서비스명 **둘 다 흰색** | `<BrandLogo trim className="h-[18px] text-white" />` + `text-base font-semibold text-white` |
| 브랜드↔네비 구분선 | 1px 세로선, 네비 있을 때만 · 1024px 이상만 (v1.10) | `hidden lg:block h-5 w-px bg-maria-green-300/40` |
| 헤더 높이 | 64px (1024px 이상 · 메뉴 없는 헤더) · 96px (1024px 미만·메뉴 있을 때 = 위 16 + 32 + 사이 8 + 32 + 아래 8, v1.10) | 앵커 보정 = `<html>` `scroll-pt-28 lg:scroll-pt-20` |
| 우측 고정폭 요소 | 좁은 화면 분기 필수 | `hidden sm:flex` 등 (§6.1·§6.2) |

> **좁은 화면 규칙(2026-07-31)**: 우측 그룹은 `shrink-0` 이라 **거기 둔 고정폭은 화면이 좁아져도
> 그대로 자리를 먹는다.** 좌측 그룹은 `min-w-0` 이라 대신 줄어들다가 **폭 0 으로 붕괴**한다 —
> 워드마크·서비스명·탭이 통째로 사라지고 페이지가 가로로 넘친다(claim 320px 에서 172px 넘침,
> §6.1 실측). 우측에 고정폭(검색창·보조 링크 묶음)을 둘 땐 **좁은 화면 분기를 함께 둔다.**
> ↳ v1.10 이후: 1024px 미만에서 첫 줄은 **브랜드 + 우측 묶음뿐**이다. 우측이 그 줄에 안 들어가면
> 우측이 줄을 바꿔 머리글이 세 줄이 된다(가로 넘침 대신 높이가 커진다 — 앵커 보정 `scroll-pt-28` 을 넘는다).
> 그래서 좁은 화면 분기 의무는 그대로다. 1024px 이상에서는 메뉴(`min-w-0`)가 줄어들고 브랜드는 남는다.
> ⚠️ 이 규칙은 **정적 감사로 강제하지 않는다**(의도적 공백). 넘침 여부는 폰트·라벨 길이에 따라
> 달라져 렌더해야만 알 수 있고, 파일 이름만으로 "헤더 우측에 들어가는 컴포넌트"를 가려낼 수도
> 없다(hub `print-tools/tool-shell.tsx` 처럼 이름이 걸리는 무관 파일이 오검출된다).
> 대신 **헤드리스 실측 절차**를 쓴다 — maria-ui 저장소의 2026-07-31 헤더 실측 기록 §계측 방법.

> **스크롤 고정 규칙(2026-07-31)**: 네비게이션 바가 있는 사내 서비스는 스크롤해도 헤더가
> 화면 상단에 붙어 따라온다. `z-40`은 앱 모달·다이얼로그(관례상 `z-50`)가 헤더를 덮게 하려는
> 값이다 — 헤더를 `z-50` 이상으로 올리면 모달 위에 헤더가 뜬다.
> ⚠️ **두 가지 필수 동반 조치**가 있다. 빠뜨리면 조용히 깨진다.
> 1. **헤더만 감싸는 래퍼 `<div>` 안에 두지 말 것.** `sticky`는 자기 부모 박스 안에서만 움직인다.
>    부모 높이가 헤더 높이와 같으면 이동할 공간이 없어 그냥 같이 스크롤돼 사라진다
>    (claim의 `print:hidden` 래퍼가 실제로 이 경우였다 — 제거로 해소). 헤더는 본문까지 포함하는
>    세로 컨테이너의 직접 자식이어야 한다.
> 2. **`<html>`에 `scroll-pt-28 lg:scroll-pt-20`**(v1.10 — 1024px 미만 112px = 두 줄 헤더 96 + 여유 16 ·
>    1024px 이상 80px = 헤더 64 + 여유 16). 없으면 `#앵커` 이동·폼 오류 필드 포커스·`scrollIntoView()`의
>    대상이 고정 헤더 뒤로 숨는다. 내부 스크롤 컨테이너를 따로 두는 화면은 그 컨테이너에 준다.
>    표면 CSS 로 거는 앱(forms 직원 표면 — [[web-ui-guidelines-v1]] §1-12)은 같은 짝을
>    `html:has(.staff-root) { scroll-padding-top: 7rem }` + `@media (min-width: 64rem) { … 5rem }` 로 건다(v1.10 전 forms 는 여유 없는 `4rem` 하나였다). 경계는 Tailwind `lg` 와 같은 `64rem` 으로 쓴다 — `1024px` 로 쓰면 브라우저 기본 글꼴을 키운 사용자에게 머리글(rem 경계)보다 여백이 먼저 줄어든다(감사가 `64rem` 만 인정한다).
>    헤더 높이에 맞춰 붙는 다른 고정 요소(예: sns 저장 실패 안내 띠 `sticky top-24 lg:top-16`)도 같은 경계를 따른다.
>    ui-audit `scroll-padding` 은 **좁은 값과 lg 값의 짝**을 요구한다(한쪽만 있으면 FAIL).

> **브랜드 규칙(2026-07-31)**: 좌상단은 **앱 이름을 타이핑한 글자가 아니라 마리아 워드마크**다
> ([[web-ui-guidelines-v1]] §1-1 — 로고는 전용 BI라 어떤 폰트로도 흉내 내면 안 된다).
> 어두운 헤더 위에서는 **100% 흰색**(`text-white`)이고 **아이보리(`text-on-dark`)는 금지**다
> (디자이너 3원칙). 워드마크 옆에는 짧은 영문 서비스명을 병기해 5앱을 구분한다
> (Console·Studio·MOU·Claims·Hub). **서비스명도 워드마크와 같은 흰색**이라 브랜드가 한 덩어리로
> 읽히고, 아이보리인 네비 탭과 위계가 갈린다(2026-07-31 사용자 결정).
> ⚠️ 워드마크 원본 `viewBox`는 `.ai` 페이지 박스라 마크 아래에 52.4/228.8 만큼 여백이 남는다.
> 그대로 가운데 정렬하면 **서비스명과 밑선이 어긋난다.** `trim`(마크 실제 경계 viewBox)
> + `items-baseline` 으로 상자 밑변을 글자 밑선에 일치시킨다.

> **활성 탭 표시 규칙(2026-07-31)**: 알약 배경은 **눈으로 보는 사용자에게만** 현재 위치를
> 알린다. 스크린리더에도 알리려면 활성 탭 링크에 `aria-current="page"`를 준다.
> 비활성 탭은 **속성 자체를 빼야** 한다 — `aria-current="false"`로 렌더하면 일부 보조기술이
> 여전히 읽는다. 정본은 `aria-current={active ? "page" : undefined}` 형태다.
> `aria-current={active}`(boolean)는 `"true"`로 렌더돼 규격 밖이므로 쓰지 않는다.
>
> **적용 범위(2026-07-31 사용자 결정)**: 1차 알약 탭 전용이 아니다. **헤더 안에서 색으로 현재
> 위치를 표시하는 링크는 모두** 같은 속성을 갖는다 — popo 의 `관리자`, claim 의 `사용 안내`·
> `휴지통`·`관리자 메뉴` 같은 우측 보조 링크(§6.1·§6.2)가 여기 해당한다. 판단 기준은 "1차냐
> 2차냐"가 아니라 **"이 링크가 지금 보고 있는 페이지를 가리키는가"** 다. 색만으로 표시하면
> 눈으로 보는 사용자에게만 전달된다는 문제는 알약이든 텍스트 링크든 똑같다.
> 5앱 모두 보조 링크와 1차 탭이 동시에 활성이 되는 경로가 없어 `aria-current` 가 한 화면에
> 둘 이상 생기지 않는다(2026-07-31 확인). 새 링크를 추가할 때 이 조건을 깨지 않는지 볼 것.

> **탭 넘침 규칙(2026-07-30, hub 사고 유래)**: 화면이 좁아 탭이 잘리면 `overflow-x-auto`만으로는
> 사용자가 스크롤 가능한 줄 모른다(hub 모바일에서 끝 메뉴가 통째로 숨었던 실사고). 잘렸을 때만
> 끝이 어두워지는 스크롤 그림자를 nav 배경 4겹 그라데이션(덮개 `local`·그림자 `scroll`)으로 넣는다.
> 정본 구현 코드가 이미 포함하므로 신규 앱은 별도 작업 불요.

> **활성 탭 자동 노출 규칙(2026-07-31)**: 그림자만으로는 "더 있다"만 알리고 **현재 어느 메뉴에
> 있는지는 못 알린다.** 넘친 상태에서 주소로 바로 들어오면 활성 알약이 스크롤 밖에 남아,
> 화면에는 전혀 무관한 첫 탭만 보인다. 경로가 바뀔 때마다 활성 탭이 보이는 자리로 오도록
> **nav 컨테이너의 `scrollLeft`를 조정한다**(§4 `useEffect`).
> - **`scrollIntoView()`를 쓰지 않는다.** 그건 조상 스크롤 컨테이너를 타고 올라가 **페이지를
>   세로로도 움직여**, sticky 헤더가 있는 화면이 열자마자 튄다. 가로 스크롤은 nav 안에서
>   끝나야 하므로 컨테이너 `scrollLeft`를 직접 민다.
> - 탭이 보이는 칸보다 **넓을 때는 왼쪽(글자 시작)을 맞춘다.** 오른쪽 맞춤은 긴 라벨의 끝만
>   남겨 무슨 메뉴인지 못 읽게 된다.
> - 가장자리 그림자(12px)에 알약이 걸리지 않게 `edge = 16px` 여유를 둔다.
>
> 근거(2026-07-31 헤드리스 실측, 인증 상태 = 운영과 동일): hub 320px 에서 메뉴가 들어갈 칸은
> **92px 인데 메뉴 전체 길이는 439px** 이라, 6개 경로 중 5개에서 활성 탭이 **0% 노출**이었다.
> 375px 에서도 4개가 0% 였다. 도입 후 375px 는 전 경로 100%, 320px 는 74~100% 가 된다.
> 같은 계산으로 5앱 모두 모바일에서 넘친다(console 8탭 중 320px 에서 1개만 온전히 보임).
> 이 규칙이 hub 전용 땜질이 아니라 정본에 있는 이유다.
> ↳ 위 수치는 v1.9 한 줄 배치 기준이다. v1.10 둘째 줄 배치 이후의 수치는 아래 「좁은 화면 배치 규칙」 근거를 본다.

> **좁은 화면 배치 규칙(2026-12-03, 사용자 결정 · v1.10)**: **1024px(Tailwind `lg`) 미만에서는 1차 메뉴가
> 머리글 둘째 줄로 내려간다.** 첫 줄 = 브랜드(워드마크 + 서비스명) + 우측 묶음(보조 링크·UserMenu),
> 둘째 줄 = 화면 폭 전체를 쓰는 메뉴 띠다. 둘째 줄에서도 넘치면 지금처럼 가로 스크롤 + 가장자리 그림자 +
> 활성 탭 자동 노출이 그대로 동작한다. 1024px 이상의 모습은 v1.9 와 같다(1280px 화면 그림이 바이트까지 같음).
> - **경계는 `lg` 하나다.** 앱마다 경계를 다르게 두는 prop·컨테이너 쿼리·실행 중 넘침 측정은 쓰지 않는다
>   — 메뉴가 한 줄에 다 들어가는 최소 폭이 앱마다 306~850px 로 달라도, 경계가 여럿이면 문서·검사·앵커 보정이
>   경계마다 늘어난다(2026-12-03 마기 3자 합의).
> - **구분선은 1024px 이상에서만** 보인다. 둘째 줄 배치에는 가를 옆자리가 없다.
> - **DOM 순서는 브랜드 → 메뉴 → 우측 그대로다.** 순서는 CSS `order` 로만 바꾼다 — Tab 순서가 화면 크기마다
>   달라지지 않게 하기 위해서다. 좁은 화면에서 Tab 은 둘째 줄 메뉴를 지나 첫 줄 오른쪽으로 돌아간다.
> - **로그인 확인 전에도 메뉴 줄 자리를 잡는다.** `gateNavOnAuth` 앱은 로그인이 확인된 뒤에 탭이 그려지는데,
>   자리가 없으면 그 순간 본문이 32px 밀려 내려간다. 미로그인으로 판정되면 자리를 걷는다.
>   자리만 잡은 빈 메뉴 줄은 `aria-hidden` 으로 접근성 트리에서 숨기고, 탭이 그려지면 속성 자체를 뺀다(v1.11 — 빈 탐색 영역을 읽지 않게).
>   같은 이유로 **우측 묶음에 최소 높이 32px(`min-h-8`)** 를 준다 — UserMenu 는 로그인 확인 전에 아무것도 그리지 않아,
>   첫 줄이 브랜드 높이(24px)였다가 메뉴가 뜨는 순간 32px 로 커지며 본문이 8px 밀린다(2026-12-03 hub 실측).
> - 버린 안: 「메뉴」 버튼 뒤로 접기(펼침 메뉴 — 이동이 두 번 누르기가 되고 열림 상태·포커스 가두기·바깥 클릭 닫기가
>   새로 생긴다) · 줄바꿈(메뉴가 여러 줄로 감겨 높이가 앱·폭마다 96~132px 로 흔들린다).
>
> **키보드 포커스 따라가기(v1.10)**: 메뉴가 넘친 상태에서 Tab 으로 간 탭이 일부라도 보이면 브라우저는 메뉴를
> 밀어 주지 않아, 포커스된 탭이 잘린 채 남는다(A8 6차 실측 — hub 768px 에서 마지막 탭이 18%만 보임).
> nav 의 `onFocus` 에서 활성 탭 자동 노출과 **같은 계산**으로 그 탭을 보이는 자리로 민다.
> **`:focus-visible` 일 때만** 민다 — 마우스·손가락으로 가장자리 탭을 누를 때 밀면 탭이 누르는 자리에서 빠져나가
> 클릭이 빗나간다(2026-12-03 마기 실측).
>
> 근거(2026-12-03 재현 측정 — 정본 값을 옮긴 정적 화면, 360·768·1280px · 원장 = maria-ui
> `docs/census/a8/round8/`): 360px hub 에서 온전히 보이는 탭이 0/6 → **3/6**, 768px 에서는 7곳 모두 메뉴 전부가
> 보인다. 대가는 1024px 미만에서 머리글이 64 → 96px(360×640 화면의 10% → 15%)로 커지는 것이고, 그 때문에
> 앵커 보정이 `scroll-pt-28` 로 바뀌었다.
> 지키는 장치(v1.12): 7앱이 본체를 byte 그대로 받으므로(§6.4) 사본은 ui-audit `app-header-shell-canonical` 이 정본과 같은지 본다.
> 정본 자신은 maria-ui `tests/app-header.test.tsx` 가 지킨다 — 배치 클래스(nav · 그 직접 부모 줄 · 같은 줄의 우측 묶음 —
> 게이트 없는 본체, 로그인 확인 중, 로그인 뒤 세 경우)는 렌더 시험으로, 포커스 따라가기·활성 탭 노출은 동작 시험으로 본다. 활성 탭 노출 연결은 ui-audit
> `header-active-scroll` 도 정본과 구문 트리를 대조한다. 배치를 정적으로 추론하던 `header-narrow` 는 hub 손복사 시절의
> 두 번째 그물이었고, hub 전환을 운영에서 확인한 뒤 걷었다.

## 3. 구조

```
┌────────────────────────────────────────────────────────────────┐
│ [워드마크] 서비스명 │ [탭] [탭]    [검색?] [secondary] [UserMenu] │
└────────────────────────────────────────────────────────────────┘
       └ 좌: 브랜드 │ 1차 탭 ──┘    └ 우: 2차 액션 ──────────┘
```

1024px 미만(v1.10 — §2 좁은 화면 배치 규칙):

```
┌──────────────────────────────────────┐
│ [워드마크] 서비스명     [secondary] [U] │  ← 첫 줄: 브랜드 + 우측
│ [탭] [탭] [탭] [탭] [탭▸               │  ← 둘째 줄: 화면 폭 전체 메뉴 띠(넘치면 가로 스크롤)
└──────────────────────────────────────┘
```

- **좌측**: 마리아 워드마크 + 서비스명(text-base font-semibold) → 세로 구분선 → 1차 네비게이션 탭(pill 형태).
  워드마크와 서비스명은 한 링크(`/`)로 묶여 한 덩어리로 읽히고, 구분선 뒤부터가 이동 메뉴다.
  v1.10 부터 브랜드·구분선·메뉴·우측은 래퍼 없이 한 줄바꿈 컨테이너의 형제이고, 우측은 `ml-auto` 로 오른쪽에 붙는다.
- **우측**: 검색·secondary 링크·UserMenu (이니셜 아바타)
- **본문 폭**: 전 앱 `max-w-7xl` 통일 (2026-06-04 결정). 헤더 inner div의 max-width도 본문과 같게 (`max-w-7xl`).

## 4. 참조 코드 (React + Tailwind 4 — 그대로 붙여 쓰지 않는다, v1.13)

> **정본 구현 = maria-ui 비공개 레지스트리 두 항목**(v1.11 — 2026-12-03 분리):
> `@maria/app-header-shell`(`registry/components/AppHeaderShell.tsx`) = **화면 전부를 그리는 본체**, Clerk 를 import 하지 않는다 ·
> `@maria/app-header`(`registry/components/AppHeader.tsx`) = `useUser()` 로그인 상태와 정본 UserMenu 를 본체에 넣는 **Clerk 감싸개**
> (`registryDependencies` 로 본체·`@maria/user-menu` 동반). 신규 앱은 정본 파일(감싸개와 `registryDependencies` 를 따라간 파일)을 직접 복사해 설치하는 것이 원칙이고,
> ClerkProvider 가 없을 수 있는 앱은 본체만 받아 앱 감싸개를 둔다(§6.4). 7앱 모두 본체를 byte 그대로 쓴다.
> 아래 코드는 레지스트리 밖에서 시각 규칙을 읽기 위한 참조다. 탭 넘침 스크롤 그림자(§2)도 정본에 포함돼 있다.
> ⚠ **그대로 붙여 쓰는 코드가 아니다**(v1.13): props 계약이 정본 본체와 다르다 — 이 참조는 `appName·tabs·active·rightSlot·secondaryLinks·maxWidth·children`
> 이고 `<main>` 까지 그리지만, 정본 `AppHeaderShell` 은 `brand·navItems·rightSlot·userMenu·navGate·linkPrefetch` 이고 활성 판정은 `usePathname()` + `alsoActiveOn`,
> `<main>` 은 그리지 않는다. 어떤 경우에도 이 코드가 아니라 maria-ui 저장소의 `registry/components/AppHeaderShell.tsx` 를 그대로 복사한다
> (웹 UI 가이드 §7 2번). 시각 규칙(클래스)은 정본과 맞춰 둔다 — 어긋나면 정본이 맞다.
> 1차 메뉴 밖 하위 흐름이 어느 탭에 속하면 그 탭 항목의 `alsoActiveOn`(경로 배열 · 정확히 일치)으로 활성을 표시한다(v1.11 — hub `/request` → 물품 탭).
> 의존성: `next/link`, `clsx` 또는 `cn`, 본문 max-width를 props로 노출 가능.
> 색 전제(v1.12): 토큰은 CSS 변수 파일로만 들어온다. 머리글이 그려지는 화면에 실리는 앱 CSS 가
> ① 정본 토큰 파일을 `@import` 하고(값 정의 — 6앱 = `@maria/tokens` 설치본 `styles/design-tokens.css` · hub = 서브모듈
> `design-system/tokens/design-tokens.css`) ② `@theme` 에 `--color-maria-green` · `--color-maria-green-300` · `--color-text-on-dark`
> (각각 같은 이름의 토큰 변수) 별칭을 두어야 `bg-maria-green`·`text-maria-green-300`·`bg-text-on-dark` 같은 클래스가 제 색으로 나온다.
> 둘 중 하나라도 없으면 빌드 오류 없이 띠·탭 색만 빠진다. 적용형·함정 = §5(2026-12-03 기준 7앱 모두 갖춤 · forms 는 직원 표면 CSS).

```tsx
import Link from "next/link";
import { useEffect, useRef, type FocusEvent } from "react";
import { cn } from "@/lib/utils";
import BrandLogo from "./BrandLogo"; // 마리아 워드마크 — @maria/brand-logo
import UserMenu from "./user-menu"; // 별도 패턴 — UserMenu v1 문서 참조

type Tab = { href: string; label: string; key: string };

// 넘친 메뉴 안에서 탭 하나를 보이는 자리로 민다(§2). 활성 탭 자동 노출과 키보드 포커스 따라가기가 같이 쓴다.
// scrollIntoView 가 아니라 컨테이너 scrollLeft 를 직접 민다: scrollIntoView 는 조상까지
// 거슬러 올라가 페이지를 세로로도 움직여, sticky 헤더가 있는 화면이 열자마자 튄다.
function revealTab(nav: HTMLElement, tab: HTMLElement) {
  const navBox = nav.getBoundingClientRect();
  const tabBox = tab.getBoundingClientRect();
  const edge = 16; // 가장자리 그림자(12px)에 알약이 걸리지 않게 두는 여유
  if (tabBox.width > navBox.width - edge * 2 || tabBox.left < navBox.left + edge) {
    // 칸보다 넓은 탭을 오른쪽에 맞추면 라벨 끝만 남는다 — 왼쪽(글자 시작)을 맞춘다.
    nav.scrollLeft -= navBox.left + edge - tabBox.left;
  } else if (tabBox.right > navBox.right - edge) {
    nav.scrollLeft += tabBox.right - (navBox.right - edge);
  }
}

// 키보드 포커스 따라가기(§2, v1.10) — :focus-visible 일 때만. 마우스로 가장자리 탭을 누를 때 밀면 클릭이 빗나간다.
function revealFocusedTab(e: FocusEvent<HTMLElement>) {
  const tab = e.target;
  if (tab instanceof HTMLElement && tab !== e.currentTarget && tab.matches(":focus-visible")) {
    revealTab(e.currentTarget, tab);
  }
}

export function PageShell({
  appName,           // 좌상단 앱 이름
  tabs,              // 1차 네비게이션 탭
  active,            // 현재 활성 탭의 key
  rightSlot,         // 검색 등 우측 보조 슬롯 (선택)
  secondaryLinks,    // 우측 secondary 링크 (선택)
  maxWidth = "max-w-7xl", // 앱별로 결정
  children,
}: {
  appName: string;
  tabs: Tab[];
  active: string;
  rightSlot?: React.ReactNode;
  secondaryLinks?: { href: string; label: string; key: string }[];
  maxWidth?: string;
  children: React.ReactNode;
}) {
  const navRef = useRef<HTMLElement>(null);

  // 활성 탭 자동 노출(§2) — 좁은 화면에서 메뉴가 넘칠 때 현재 탭을 보이는 자리로 끌어온다.
  useEffect(() => {
    const nav = navRef.current;
    if (!nav) return;
    const tab = nav.querySelector<HTMLElement>('[aria-current="page"]');
    if (!tab) return;
    revealTab(nav, tab);
  }, [active]); // 정본은 usePathname() 을 쓴다 — 현재 위치가 바뀔 때마다 다시 맞춘다

  return (
    // ⚠️ 헤더는 이 세로 컨테이너의 직접 자식이어야 한다(§2 — 헤더만 감싸는 래퍼 div 금지).
    <div className="flex flex-1 flex-col">
      <header className="bg-maria-green print:hidden sticky top-0 z-40">
        {/* 1024px 미만 = 메뉴가 둘째 줄(§2 좁은 화면 배치 규칙 · 높이 96px). 래퍼 없이 형제로 두고 order 로만 옮긴다. */}
        <div
          className={cn(
            "mx-auto flex flex-wrap items-center gap-x-4 gap-y-2 px-6 lg:flex-nowrap",
            tabs.length > 0 ? "pt-4 pb-2 lg:pb-4" : "py-4",
            maxWidth,
          )}
        >
          {/* 브랜드 = 워드마크 + 서비스명. items-baseline + trim 이라야 밑선이 맞는다(§2). */}
          <Link
            href="/"
            aria-label={`마리아 ${appName}`}
            className="flex shrink-0 items-baseline gap-2.5 transition-opacity hover:opacity-80"
          >
            <BrandLogo className="h-[18px] text-white" title="" trim />
            <span className="text-base font-semibold whitespace-nowrap tracking-tight text-white">
              {appName}
            </span>
          </Link>
          {/* 브랜드와 이동 메뉴의 경계. 네비가 없으면 가를 것도 없다. */}
          {/* 둘째 줄 배치(1024px 미만)에서는 가를 옆자리가 없어 숨긴다. */}
          {tabs.length > 0 && <span aria-hidden className="hidden h-5 w-px shrink-0 bg-maria-green-300/40 lg:block" />}
          {/* 탭 넘침 규칙(§2): 잘렸을 때만 끝이 어두워지는 스크롤 그림자.
              덮개(bg색)는 내용과 함께 스크롤(local), 그림자는 상자에 고정(scroll) —
              끝까지 밀면 덮개가 그림자를 가려 사라진다. */}
          {/* 탭이 없으면 둘째 줄 자체를 그리지 않는다(빈 min-h-8 줄이 남으면 머리글이 104px 가 된다). */}
          {tabs.length > 0 && (
          <nav
            ref={navRef}
            onFocus={revealFocusedTab}
            className="order-last -mx-6 flex min-h-8 min-w-0 grow basis-full items-center gap-1 overflow-x-auto px-6 lg:order-none lg:mx-0 lg:grow-0 lg:basis-auto lg:px-0"
            style={{
              background:
                "linear-gradient(to right, var(--maria-green), var(--maria-green)) left/24px 100% no-repeat local, " +
                "linear-gradient(to right, var(--maria-green), var(--maria-green)) right/24px 100% no-repeat local, " +
                "radial-gradient(farthest-side at 0 50%, rgba(0,0,0,0.55), transparent) left/12px 100% no-repeat scroll, " +
                "radial-gradient(farthest-side at 100% 50%, rgba(0,0,0,0.55), transparent) right/12px 100% no-repeat scroll",
            }}
          >
            {tabs.map((t) => (
              <Link
                key={t.key}
                href={t.href}
                // 현재 위치를 스크린리더에 알린다(§2 활성 탭 표시 규칙).
                // 비활성은 속성 자체를 빼야 한다 — "false" 는 일부 AT 가 여전히 읽는다.
                aria-current={active === t.key ? "page" : undefined}
                className={cn(
                  "rounded-md px-3 py-1.5 text-sm font-semibold whitespace-nowrap transition-colors",
                  active === t.key
                    ? "bg-text-on-dark text-maria-green"
                    : "text-maria-green-300 hover:text-text-on-dark",
                )}
              >
                {t.label}
              </Link>
            ))}
          </nav>
          )}
          {/* min-h-8 = 사용자 메뉴가 로그인 확인 전 비어 있어도 첫 줄 높이를 잡는다(§2 좁은 화면 배치 규칙). */}
          <div className="ml-auto flex min-h-8 shrink-0 items-center gap-3">
            {rightSlot}
            {secondaryLinks?.map((l) => (
              <Link
                key={l.key}
                href={l.href}
                // 보조 링크도 현재 페이지를 가리키면 같은 속성을 갖는다(§2 적용 범위).
                // 색으로만 표시하면 눈으로 보는 사용자에게만 전달되는 건 알약과 똑같다.
                aria-current={active === l.key ? "page" : undefined}
                className={cn(
                  "text-sm font-semibold transition-colors",
                  active === l.key
                    ? "text-text-on-dark"
                    : "text-maria-green-300 hover:text-text-on-dark",
                )}
              >
                {l.label}
              </Link>
            ))}
            <UserMenu />
          </div>
        </div>
      </header>
      <main className={cn("mx-auto w-full flex-1 px-6 py-6", maxWidth)}>{children}</main>
    </div>
  );
}
```

## 5. 필수 토큰

신규 앱 `globals.css`에 다음 토큰이 정의되어 있어야 한다 (마리아 v2.1):

```css
--color-maria-green: #1E3131;
--color-maria-green-300: #A8BABA;   /* 다크 헤더 위 보조 텍스트 */
--color-maria-green-400: #7E9897;
--color-maria-green-500: #6E827D;
--color-maria-green-600: #4A605C;
--color-maria-green-700: #2D4544;   /* 다크 헤더 위 인풋 배경 */
--color-text-on-dark: #F4EEED;      /* 아이보리. ⚠️ #FFFFFF 아님 — tokens/design-tokens.css 와 일치 */
```

색 hex 값은 **레포 루트 `tokens/design-tokens.css`와 일치해야 한다**. 임의로 옮겨 적지 말고 그대로 가져올 것.
> 참고: 위 `--color-*` 정의는 Tailwind v4 **`@theme` 계층**이다(`:root`에 두면 유틸리티 클래스가 생성되지 않음). 표준 적용형은 raw 토큰(`design-tokens.css`)을 `@import`한 뒤 `@theme inline`에서 `--color-maria-green: var(--maria-green);`처럼 var() 매핑하는 것 — popo·console 적용형 참조. 이렇게 하면 hex가 한 곳(design-tokens.css)에만 존재한다.
> ⚠️ **함정(2026-06-04 실제 사고)**: `globals.css`에서 `@import "design-tokens.css"` **뒤**에 `:root { --text-on-dark: #FFFFFF }` 같은 override 를 두면 토큰값(#F4EEED)을 가려 **라이브가 흰색**이 된다. 토큰을 재정의하지 말 것. 검증은 파일이 아니라 **배포된 CSS**(`/_next/static/chunks/*.css` 의 `--text-on-dark:` 정의)로 한다.

## 6. 변형

### 6.1 검색 슬롯이 있는 경우 (claim 사례 — 2026-08-22 서비스 폐기, 규격은 유효)

`rightSlot`에 검색 인풋을 넣는다. 다크 배경 위 인풋 스타일 — **좁은 화면 분기가 규격의 일부다**:

```tsx
{/* 우측 그룹은 shrink-0 라 고정폭이 그대로 자리를 먹는다 — 좁은 화면에선 통째로 접는다. */}
<form className="hidden sm:flex items-center">
  <Input
    className="h-8 w-32 lg:w-[220px] border-maria-green-700 bg-maria-green-700 pl-7 text-xs text-text-on-dark placeholder:text-maria-green-300 focus-visible:border-text-on-dark focus-visible:ring-text-on-dark/30"
  />
</form>
```

> **220px 를 그냥 두면 안 되는 이유(2026-07-31 실측)**: 폭이 220px 로 고정된 채 `shrink-0` 우측
> 그룹 안에 있으면 320px 화면에서 우측만 451.9px 를 먹어(검색 220 + 보조 링크 151.8 + 아바타 32
> + 간격 48) **좌측 그룹이 폭 0 으로 붕괴**한다 — 워드마크·서비스명·탭이 통째로 사라지고 페이지가
> 가로로 172px 넘친다(375px 117 · 414px 78 · 768px 부터 정상). 검색을 아예 없애도 보조 링크만으로
> 219.8px 이라 부족하므로 **§6.2 와 함께 접어야** 한다.
> 접은 뒤: 320px 가로 넘침 0 · 탭 자리 73px · 활성 탭 100%. **1024px 이상은 변화 없음.**
> 검색 기능 자체는 `/lookup` 페이지에 그대로 있어 헤더에서만 접는 것이다.

### 6.2 관리자 전용 링크 (popo·claim 에서 추출 — 2026-12-14 현재 두 앱 모두 이 링크가 없다, 규격은 유효)

`secondaryLinks`에 조건부로 추가하거나, 상위에서 권한 검사 후 props로 전달.

**좁은 화면(태블릿 미만)에서는 숨긴다** — `hidden md:inline`. 링크 3개가 151.8px + 간격이라
검색을 접어도 이것만 남으면 320px 에서 좌측이 못 들어온다(§6.1 실측). 1차 탭과 브랜드가
헤더의 본질이고 보조 링크는 넓은 화면의 편의다.
⚠️ 접는 대가로 **좁은 화면에서는 그 링크가 유일 진입점이던 화면에 헤더로 못 간다.** claim 은
`사용 안내`·`휴지통` 이 여기 해당한다(사용자 승인 2026-07-31 — claim 은 입력 위주라 사실상 PC 앱).
새 앱에서 이 변형을 쓸 땐 그 화면에 다른 진입점이 있는지 먼저 볼 것.

이 링크들도 **현재 페이지를 가리키면 `aria-current="page"`를 갖는다**(§2 적용 범위,
2026-07-31). 색만 바꾸고 속성을 빼면 알약 탭과 같은 문제가 그대로 남는다.
정본을 안 거치고 앱이 직접 그리는 링크(popo `관리자`, claim `사용 안내`·`휴지통`·
`관리자 메뉴`)라 **앱 쪽에서 손으로 넣어야** 하고, ui-audit `header-aria-current` 가
"색으로 활성을 표시하는데 속성이 없는 링크"를 잡는다.

### 6.4 Clerk 게이트 앱 (hub)

로그인 기능을 끌 수 있어 ClerkProvider 가 없을 수 있는 앱은 Clerk 감싸개 `AppHeader` 를
쓸 수 없다(감싸개는 `useUser()`를 무조건 호출 → Provider 없으면 크래시). 이 경우 **본체 `@maria/app-header-shell` 을
그대로 받고, 앱 감싸개가 사용자 메뉴를 게이트가 켜졌을 때만 넣는다**(UserMenu 는 `next/dynamic` 으로 렌더될 때만 로드 —
게이트 OFF 에서는 머리글이 사용자 메뉴를 그리지 않아 Clerk 훅을 부르지 않는다). 게이트가 꺼져도 같은 본체를 그린다 — 로그인 기능을 끈 상태도 측정에 쓰이므로, 그 상태 전용 간이 머리글을 두면 측정 경로가 운영과 다른 코드를 그리게 된다.
적용형: hub `components/site-header.tsx`(메뉴 목록 · 「내 접수 내역」 · 게이트별 사용자 메뉴만 가진 감싸개, v1.11).

> v1.11(2026-12-03, A8 10차 · 마기 3자 합의) 이전에는 hub 가 **시각 사양을 손으로 복제한 이식본**을 썼다. 정본이 바뀔 때마다
> 손으로 따라와야 했고, 감사도 byte 대조 대신 추론 판정(구문 트리)에 기대야 했다. 장애물은 Clerk 하나였으므로 정본을
> Clerk 를 모르는 본체와 Clerk 감싸개로 갈라 해소했다. 버린 안: 로그인 기능을 끈 상태(되돌림용) 철거 · 로그인 기능을 끈 상태에도 ClerkProvider 상시 ·
> 한 파일 안 조건부 훅 · 그 상태 전용 간이 머리글 · 7앱이 새 Clerk 래퍼를 쓰는 모양(6앱 호출부 변경) · `activeHref` prop.

hub 는 감싸개 대신 본체 `components/AppHeaderShell.tsx` 와
워드마크 `components/BrandLogo.tsx`(본체가 `./BrandLogo` 를 상대 경로로 부른다 — v1.11 에 옛 `brand-logo.tsx` 에서 개명)를
**복사**한다(byte-identical). 둘 다 Clerk 와 무관하다.

> ⚠️ 복사본은 정본이 바뀌어도 **자동으로 따라오지 않는다.** 정본을 고쳤으면 hub 에도 다시 복사하고
> `shasum` 으로 대조한 뒤 `node scripts/ui-audit.mjs --static-only hub` 로 확인한다. ui-audit 이
> `app-header-shell-canonical`(byte 대조 · hub required)과 `app-header-wired`(본체를 JSX 로 쓰는 파일이 있고, 본체 밖 **어느 소스 파일에도** 녹색 띠 `<header>` 가 없는가 —
> 쓰지 않는 옛 손머리글 파일도 FAIL 이니 지운다 · `<header>` className 에는 변형을 붙인 것까지 녹색 배경 토큰을 두지 않는다 ·
> 머리글이 화면에서 통째로 사라지는 회귀는 이 검사의 대상이 아니다)로 지킨다.
> hub 의 실제 배선(레이아웃 → `site-header` → 본체 · 로그인 기능을 끈 상태의 Clerk 비호출)은 hub `scripts/test-header-wiring.mjs`(`pnpm test`)가 두 파일의 모양을 고정해 지킨다
> (의미 추론이 아니라 허용 모양 고정 — 감싸개 구조를 바꾸면 이 시험도 같이 고친다).
> 머리글 마크업·스크롤 동작은 본체 몫이라 hub 감싸개에서 고치지 않는다.

### 6.5 헤더 링크 prefetch 를 꺼야 하는 앱 (labs)

정본 AppHeader 의 `linkPrefetch?: boolean` prop(v1.9). 미지정 = Next 기본(다른 앱 변화 없음).
`linkPrefetch={false}` 는 **헤더가 화면에 떠 있는 것만으로 링크 대상 페이지의 SSR·DB 조회가
발화하면 안 되는 앱**용이다 — labs 는 유휴 DB(Neon autosuspend)를 헤더 prefetch 가 계속
깨워 과금이 커지던 실사고(P6-C, 2026-07-07) 재발 방지로 이 값을 켠다(끈다). 브랜드 링크·네비
탭 링크 양쪽에 적용된다. 일반 앱은 지정하지 말 것 — 체감 속도를 이유 없이 포기하게 된다.

### 6.3 UserMenu

별도 패턴 — 정본 구현은 maria-ui 비공개 레지스트리 `@maria/user-menu`(`registry/components/UserMenu.tsx`, console·popo 정본의 byte-identical 복제층). 신규 앱은 정본 파일을 직접 복사해 설치한다(딸린 `@maria/tokens` 토큰 파일도 함께 — maria-ui `AGENTS.md` 「첫 배달 확인 목록」). 이니셜 아바타 + 이름·이메일·로그아웃만. Clerk의 `UserButton` 그대로 쓰지 말 것 (사내 도구에 불필요한 "계정 관리" 노출 방지).

## 7. 인쇄 처리

헤더는 `print:hidden`으로 인쇄 시 자동 제거된다 (잉크·종이 절약, 청구서·보고서 캡처에 헤더가 끼어드는 것 방지).

## 8. 적용 현황

| 앱 | 도메인 | 서비스명 | 본문 폭 | 비고 |
|---|---|---|---|---|
| claim | claims.maria-baby.com | Claims | `max-w-7xl` | 의료 청구 |
| console | console.maria-baby.com | Console | `max-w-7xl` | 통합 어드민 |
| popo-studio | popo-studio.maria-baby.com | Studio | `max-w-7xl` | 미디어 생성 |
| mou-admin | mou-admin.maria-baby.com | MOU | `max-w-7xl` | 진료 접수 (토큰 클래스명만 `on-dark` 등으로 다름, 값 동일) |
| hub | hub.maria-baby.com | Hub | `max-w-7xl` | 분원 허브. Clerk 게이트 앱(§6.4) — 본체 `AppHeaderShell.tsx`·워드마크 `BrandLogo.tsx` 를 byte 사본으로 받고 `site-header.tsx` 는 앱 감싸개다(v1.11). 정본이 바뀌면 **다시 복사해야** 하고, 그 드리프트는 ui-audit byte 대조가 잡는다. `/request` → 물품 탭 활성은 `alsoActiveOn`. 좁은 콘텐츠 페이지(자료실·신청 등)의 `max-w-4xl` 본문 컬럼은 §3 위반 아님(페이지 내부 컬럼 폭) |
| sns | sns.maria-baby.com | SNS | `max-w-7xl` | SNS 콘텐츠 제작·발행. `gateNavOnAuth`(로그인 확인 뒤 탭 표시) · 우측 받은 편지함 배지(상한 표기 「9+」). 헤더 높이에 붙는 저장 실패 안내 띠 = `sticky top-24 lg:top-16`(v1.10) |
| forms | forms.maria-baby.com (직원 표면 `app/(staff)/`) | 폼 관리 | `max-w-7xl` | 고객만족도 당첨자 선정 화면만 헤더([[web-ui-guidelines-v1]] §1-12 — 공개 설문·당첨자 폼은 셸 적용 대상 부재). 앵커 보정은 루트 `<html>` 이 아니라 표면 CSS `html:has(.staff-root)` 의 짝(`7rem` · `@media (min-width: 64rem)` 안 `5rem`). `linkPrefetch={false}` |
| labs | labs.maria-baby.com | Labs | `max-w-7xl` | 배양기 보조 모니터링. **운영자 영역만 헤더** — 공개 토큰 페이지(알림톡으로 여는 조회 화면)는 Clerk JS 를 넣지 않는 가벼운 화면이라 헤더 비대상. `linkPrefetch={false}`(§6.5 — DB wake 방지) |

**5앱 전수 적용 완료(2026-07-31)** — 헤더 계약(워드마크 브랜드·`sticky top-0 z-40`·`scroll-pt-20`·
활성 탭 `aria-current`)이 5앱 모두에 들어갔고, 5앱 모두 ui-audit 대상이다.
**좁은 화면 배치(v1.10, 2026-12-03)** — 현재 적용 대상은 claim 을 뺀 7곳(console·popo·mou·labs·sns·forms 직원 표면 =
정본 설치본 · hub = 본체 사본(v1.11 전에는 이식본))이다. 앵커 보정은 `scroll-pt-28 lg:scroll-pt-20`(forms 는 표면 CSS 의 같은 짝)으로 바뀌었다.
claim 은 2026-08-22 서비스 폐기·동결로 재동기 대상이 아니다(표의 행은 이력으로 남긴다).

서비스명은 **짧은 영문 한 단어**가 원칙이다(2026-07-31 결정) — 워드마크가 이미 "마리아"를 말하고
있으므로 옆 글자는 어느 서비스인지만 가르면 된다. 신규 앱 합류 시 이 표에 한 줄 추가하고 PR을 보낸다.

## 9. 변경 이력

- **v1 (2026-05-07)**: 초안. popo-studio + claim 헤더를 통일하면서 추출.
- **v1.1 (2026-06-04)**: 4앱(claim·console·popo·mou) 전수 통일 반영. 본문 폭 `max-w-7xl` 통일, `text-on-dark` = 아이보리 `#F4EEED` 로 정정(§5 필수토큰의 `#FFFFFF` 오기 수정 — 이 오기를 console·popo 가 globals override 로 따라가 drift 원인이 됐음). 활성 탭 알약·로그인·파비콘·제목 등 전체 규칙은 같은 폴더 `web-ui-guidelines-v1.md` 참조.
- **v1.2 (2026-06-11)**: §5에 `--color-*` = Tailwind v4 `@theme` 계층 명시(`:root` 오배치 방지) + var() 매핑 표준 적용형 추가. §6.3 UserMenu 정본을 maria-ui 레지스트리 `@maria/user-menu`로 지정(TODO 해소).
- **v1.3 (2026-07-30)**: 탭 넘침 가장자리 스크롤 그림자 규칙 추가(§2·§4 — hub 모바일 실사고 유래, 5앱 정본 일괄 반영). 정본 구현을 maria-ui 레지스트리 `@maria/app-header`로 명시(§4). hub 합류(§6.4 Clerk 게이트 이식본 변형·§8). 미해결: 헤더 `print:hidden`이 §2·§7 계약과 달리 4앱 설치본에 없음(결정 대기) · hub 본문 폭 `max-w-6xl`(§3 통일 미실시).
- **v1.4 (2026-07-30)**: v1.3 미해결 2건 종결. ① `print:hidden`을 레지스트리 정본+5앱 설치본에 실반영(§2·§7 계약 준수로 결정). ② hub 본문 폭 `max-w-6xl`→`max-w-7xl` 통일(§3 합류 — 홈·언론보도·비품·푸터·인쇄도구 셸 5곳, 페이지 내부의 좁은 콘텐츠 컬럼 `max-w-4xl`은 유지).
- **v1.5 (2026-07-31)**: ① **스크롤 고정** — 네비게이션 바가 있는 사내 서비스는 헤더가 상단에
  붙어 따라온다(`sticky top-0 z-40`). 동반 조치 2건을 §2에 못박음: 헤더만 감싸는 래퍼 div 금지
  (claim 실사고), `<html>`에 `scroll-pt-20`(앵커·포커스 대상이 헤더 뒤로 숨는 회귀 방지 — Codex 지적).
  ② **브랜드를 텍스트에서 워드마크로** — 좌상단 앱 이름 타이핑을 폐기하고 `@maria/brand-logo`
  워드마크(흰색) + 짧은 영문 서비스명으로 교체. 원본 viewBox 의 아래 여백 탓에 밑선이 어긋나는
  문제는 `trim` + `items-baseline` 으로 해소(사용자 시각 QA 지적). ③ 브랜드와 네비 사이 세로 구분선(좌측 gap-6→gap-4). 서비스명 색은 워드마크와 같은 흰색.
  ④ 서비스명 표기를 §8 표에 명시(Console·Studio·MOU·Claims·Hub).
- **v1.6 (2026-07-31)**: **활성 탭 `aria-current="page"`**(§2 표·활성 탭 표시 규칙·§4 코드).
  지금까지 현재 위치가 알약 배경으로만 표시돼 스크린리더 사용자에게는 전달되지 않았다.
  비활성 탭은 속성 자체를 뺀다(`"false"` 는 일부 AT 가 읽음). ui-audit `header-aria-current`
  가 계약을 강제한다 — 삼항을 분해해 **조건·참분기·거짓분기를 따로** 본다(토큰 존재만 보면
  `!active ? "page" : undefined` 같은 분기 반전이 통과한다. 실측으로 확인하고 강화했다).
  같은 날 §2 표의 **우측 영역 gap 오기 정정**(`gap-4`→`gap-3`, 2026-06-05 claim 수렴 때
  바뀐 값을 표에 반영하지 않아 문서만 옛 값으로 남아 있었다).
  ※ 이 절의 v1.4/v1.5 순서가 뒤바뀌어 있어 함께 바로잡았다(내용 변경 없음).
- **v1.7 (2026-07-31)**: ① **활성 탭 자동 노출**(§2 규칙·§4 `useEffect`). 좁은 화면에서 메뉴가
  넘치면 활성 알약이 스크롤 밖에 남아 무관한 첫 탭만 보였다 — 헤드리스 실측에서 hub 320px
  6개 경로 중 5개가 활성 탭 **0% 노출**이었고(메뉴 칸 92px vs 메뉴 길이 439px), 같은 계산으로
  **5앱 전부** 모바일에서 넘친다. 경로가 바뀔 때마다 nav 컨테이너 `scrollLeft` 를 조정한다.
  `scrollIntoView()` 는 금지 — 조상을 타고 올라가 페이지를 세로로도 움직여 sticky 헤더 화면이
  튄다. 칸보다 넓은 탭은 왼쪽(글자 시작) 맞춤. 도입 후 375px 전 경로 100%, 320px 74~100%.
  ② **`aria-current` 적용 범위 확정**(§2·§6.2, 사용자 결정) — 1차 알약 탭 전용이 아니라
  **헤더에서 색으로 현재 위치를 표시하는 모든 링크**. popo `관리자`, claim `사용 안내`·
  `휴지통`·`관리자 메뉴` 가 대상이다. ui-audit 이 "색으로 활성을 표시하는데 속성이 없는 링크"를
  FAIL 로 잡는다.
- **v1.8 (2026-07-31)**: **좁은 화면 규칙**(§2 표·규칙 블록·§6.1·§6.2). 우측 그룹은 `shrink-0`
  이라 거기 둔 고정폭이 화면이 좁아져도 자리를 그대로 먹고, `min-w-0` 인 좌측이 대신 **폭 0 으로
  붕괴**한다. claim 실측: 320px 에서 우측만 451.9px(검색 220 + 보조 링크 151.8 + 아바타 32 +
  간격 48) → 워드마크·`Claims`·탭 5개가 통째로 사라지고 페이지가 가로로 **172px 넘침**
  (375px 117 · 414px 78 · 768px↑ 정상). 검색만 접어도 보조 링크 219.8px 이라 부족해 **둘 다**
  접는다 — 검색 `hidden sm:flex` + `w-32 lg:w-[220px]`, 보조 링크 `hidden md:inline`(사용자 승인).
  접은 뒤 320px 가로 넘침 0 · 탭 자리 73px · 활성 탭 100%, **1024px 이상 변화 없음**.
  이 규칙은 정적 감사로 강제하지 않는다(렌더해야 알 수 있고 파일명으로 대상을 못 가린다) —
  헤드리스 실측 절차로 대신한다. 대가: 좁은 화면에서 `사용 안내`·`휴지통` 에 헤더로 못 간다.
- **v1.9 (2026-08-04)**: 정본 AppHeader 에 `linkPrefetch?: boolean` prop 추가(§6.5 — 미지정=Next
  기본이라 기존 4앱 시각·동작 변화 0). labs 합류(§8 — 6번째 적용 앱, 운영자 영역 한정 헤더·
  `linkPrefetch={false}`·서비스명 Labs).
- **v1.10 (2026-12-03)**: **좁은 화면 배치 — 1024px 미만에서 메뉴를 머리글 둘째 줄로**(사용자 결정 「추천대로」 ·
  설계 = 마기 3자 합의 · 판단 페이지와 재현 측정은 내부 문서에 있다).
  A8 6차 O1(hub 360px 메뉴 칸 약 52px · 768px 마지막 탭 포커스 전후 18%)의 처방이다. §2 표(상하 패딩·줄 간격·
  좁은 화면 배치·키보드 포커스 따라가기·구분선·헤더 높이 64/96px)·좁은 화면 배치 규칙 블록·스크롤 고정 규칙 2
  (`<html>` `scroll-pt-28 lg:scroll-pt-20`)·§3 그림·§4 코드·§6.4·§8(sns·forms 행 추가) 개정.
  **키보드 포커스 따라가기** 신설 — nav `onFocus` 에서 활성 탭 자동 노출과 같은 계산을 `:focus-visible` 일 때만 부른다.
  1024px 이상의 모습은 v1.9 와 같다. ui-audit: `header-narrow` 신설(배치 클래스 + 스크롤 동작 정본 일치) · `scroll-padding` 이 좁은 값과 lg 값의 짝을 요구
  (옛 정규식은 `lg:scroll-pt-20` 하나만 있어도 통과했다) · forms 표면 CSS 도 짝을 요구. 경계를 앱별로 두는 안
  (prop·컨테이너 쿼리·실행 중 넘침 측정)·펼침 메뉴·줄바꿈은 버렸다(§2 규칙 블록).
- **v1.11 (2026-12-03)**: **정본을 본체와 Clerk 감싸개로 분리 · hub 머리글 수렴**(A8 10차 · 마기 3자 합의 · 종합은 내부 문서). 본체 `@maria/app-header-shell`(화면 전부, Clerk 없음)과
  감싸개 `@maria/app-header`(`useUser()`·UserMenu 주입 · 6앱 호출부 불변)로 갈랐다(§4). hub 는 본체를 byte 사본으로 받고
  `site-header.tsx` 는 앱 감싸개다(§6.4 — 손복사 이식본 폐지 · 로그인 기능을 끈 상태 유지 · 워드마크 사본 `brand-logo.tsx` → `BrandLogo.tsx`).
  `NavItem.alsoActiveOn` 신설(1차 메뉴 밖 하위 흐름의 활성 탭 — hub `/request`) · 로그인 확인 전 빈 메뉴 줄 `aria-hidden`(§2).
  ui-audit: `app-header-shell-canonical`(7앱 required) · `app-header-wired`(본체를 JSX 로 쓰는 파일이 있고 본체 밖 어느 파일에도 녹색 띠 `<header>` 가 없는가 — 도달 경로 추론은 Codex 4b 회차마다 새로 뚫려 걷었다) 신설 ·
  `header-narrow` 의 스크롤 동작 판정 기준을 본체로 옮김(hub 몫은 운영 확인 뒤 별도 묶음에서 걷는다) · hub 배선 고정 시험 `scripts/test-header-wiring.mjs` 신설.
  화면 변화: hub 의 로그인 기능을 끈 상태에서 좁은 폭 첫 줄이 우측 묶음 최소 높이만큼 24 → 32px(켠 상태와 같아짐) — 그 밖 0.
- **v1.12 (2026-12-03)**: **감사 정리 — 문서만 바뀌고 화면·코드 규격은 그대로다**(A8 10차 후속 묶음 · maria-ui 원장 `docs/census/a8/round10/` §4).
  ui-audit `header-narrow` 를 걷었다(마기 결론 4 — hub 전환을 운영에서 확인한 뒤). 7앱이 본체를 byte 그대로 받아 그 판정이 앱마다 보던
  파일은 정본 사본뿐이었고, 정본 자신의 배치 클래스는 maria-ui `tests/app-header.test.tsx` 렌더 시험으로 옮겼다(§2 「지키는 장치」).
  §4 에 색 전제를 적었다 — 정본 토큰 파일 `@import`(6앱 설치본 · hub 서브모듈)와 `@theme` 색 별칭 3개(토큰은 CSS 변수 파일로만 들어온다 — 둘 중 하나라도 없으면 빌드 오류 없이 색만 빠진다 · 적용형 = §5).
- **v1.13 (2026-12-14)**: **낡은 서술 정리 — 화면·코드 규격은 그대로다**(종합 점검 판 4 M-471·M-472). 머리의 레퍼런스 줄을 정본 구현(레지스트리
  두 항목)으로 바꾸고 claim 은 폐기 표기 · §6.1·§6.2 제목에 claim 폐기·두 링크 부재 표기 · §4 참조 코드 탭에 정본과 같은 `whitespace-nowrap`(maria-ui `e3147a5`
  2026-06-04 이후 정본에만 있었다) · §4 머리에 props 계약 차이와 "비상 때도 정본 파일 복사" 경고(웹 UI 가이드 §7 2번 v1.100 과 같은 결정) · §4 제목 「카피 가능 코드」→「참조 코드」 · 머리 문단의 "보고 카피" 안내를 정본 설치로.
- **v1.14 (2026-12-18)**: **공개 저장소의 내부 경로 서술 축약 — 화면·코드 규격은 그대로다**(종합 점검 판 8 마6 M-469 · 웹 UI 가이드 v1.102 와 같은 묶음).
  인계 문서·창고 경로와 labs 운영자·토큰 화면 경로 목록을 일반 표현으로 바꾸고, 축약표가 고른 인증 게이트 서술(§6.4 「버린 안」 목록 포함)의 용어를 「로그인 기능을 끈 상태」로 바꿨다(나머지 「게이트」 서술은 그대로).
  §6.4 의 hub 번들 구조 설명 한 문장은 디자인 규칙과 무관해 뺐다.
- **v1.15 (2026-12-21)**: **설치 = 정본 직접 복사 — 화면·코드 규격은 그대로다**(종합 점검 판 10 카드 2 · 웹 UI 가이드 v1.103 과 같은 묶음). 레지스트리 서빙을 끝내기로 해
  머리 문단·§4 머리·§6.3 의 `shadcn add` 설치 안내를 정본 파일 직접 복사로, §6.4 hub 문장의 「`shadcn add` 를 쓸 수 없으므로」를 「감싸개 대신」으로 바꿨다.
