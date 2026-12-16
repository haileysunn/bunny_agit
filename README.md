# 🐰 bunnyAgit

<div align="center">
  <img src="public/assets/images/logo_rabbit.png" alt="bunnyAgit Logo" width="200"/>
  
  ### 길 위에서 찾은 우리만의 아지트
  **흡연자들을 위한 특별한 공간 정보 공유 플랫폼**
  
  [![Built with Amazon Q](https://img.shields.io/badge/Built%20with-Amazon%20Q-FF9900?logo=amazon-aws)](https://aws.amazon.com/q/)
  [![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
  [![Version](https://img.shields.io/badge/version-1.0.0-7C4DFF)]()
</div>

---

## 🌟 브랜드 스토리

### "토끼처럼 빠르게, 아지트처럼 편안하게"

bunnyAgit은 단순한 흡연구역 찾기를 넘어, **흡연자들의 커뮤니티 공간**을 만들어갑니다.

#### 🐇 왜 토끼인가요?

- **빠른 정보 공유**: 토끼의 민첩함처럼, 실시간으로 업데이트되는 흡연구역 정보
- **커뮤니티 연결**: 토끼굴처럼 연결된 사용자들의 네트워크
- **안전한 은신처**: 토끼의 보금자리처럼, 편안하게 쉴 수 있는 공간 제공

#### 🗺️ 우리의 미션

> "길 위의 모든 흡연자가 편안하게 쉴 수 있는 아지트를 찾을 수 있도록"

**우리가 해결하는 문제들:**
- ❌ 흡연구역을 찾아 헤매는 시간
- ❌ 불친절한 시설 환경
- ❌ 정보 부족으로 인한 불편함

**bunnyAgit의 솔루션:**
- ✅ 지도 기반 실시간 정보 제공
- ✅ 커뮤니티 기반 리뷰 시스템
- ✅ 기여에 대한 보상 시스템

---

## ✨ 주요 기능

### 🔐 사용자 인증
- 이메일/비밀번호 회원가입 및 로그인
- Google 소셜 로그인
- 비밀번호 재설정 (이메일 인증)
- 사용자 프로필 관리
- 로그아웃 기능

### 🗺️ 스마트 지도
- Kakao Maps 기반 실시간 흡연구역 표시
- 현재 위치 중심 자동 탐색
- 🔍 **실시간 검색 기능** (이름/주소 검색)
- 마커 클릭으로 상세 정보 확인
- 내 위치로 이동 버튼
- 🏢 **공공데이터 연동** (서울시 7개 구 흡연구역 데이터 등록 완료)

### 🥕 아지트 제보
- 새로운 흡연구역 등록
- 위치 정보 자동 입력 (GPS)
- 100m 이내 제보 검증 시스템
- 3명 이상 제보 시 지도에 표시
- 실내/실외 정보 제공

### ⭐ 리뷰 시스템
- 5점 척도 청결도 평가
- 이용 가능 여부 체크
- 실시간 신뢰도 점수 (최근 7일 기준)
- 공공데이터는 제공 시점 기준 신뢰도 부여
- 사용자 코멘트 작성
- 최신 리뷰 목록 표시

### 🛠️ 관리자 기능
- CSV 파일 업로드를 통한 공공데이터 동기화
- 컬럼 매핑 UI (시설명, 주소, 위도, 경도, 실내외 구분)
- 주소 기반 자동 좌표 변환 (Kakao Geocoding API)
- 중복 데이터 자동 감지 및 날짜 업데이트
- 진행상황 프로그레스바
- 관리자 권한 체크 (이메일 기반)

### 🎨 UI/UX 특징
- **다크모드/라이트모드** 지원
- ESC 키로 모달 빠르게 닫기
- 로딩 스피너로 상태 표시
- 토스트 알림으로 즉각적인 피드백

---

## 🛠️ 기술 스택

### Frontend
- **Framework**: Next.js 14
- **Language**: TypeScript
- **UI Library**: React
- **Styling**: Tailwind CSS

### Backend & Database
- **BaaS**: Supabase
- **Database**: PostgreSQL
- **Storage**: Supabase Storage
- **Authentication**: Supabase Auth

### External APIs
- **Map**: Kakao Maps API
- **Geocoding**: Kakao Geocoding API (주소 → 좌표 변환)
- **Location**: Geolocation API
- **Public Data**: 서울시 공공데이터 (광진구, 관악구, 노원구, 중구, 서대문구 등)

### Development Tools
- **AI Assistant**: Amazon Q Developer (Vibe Coding), Claude Code (유지보수·개선)
- **Version Control**: Git
- **Package Manager**: npm

---

## 📦 시작하기

### 1️⃣ 저장소 클론

```bash
git clone https://github.com/haileysunn/bunny_agit.git
cd bunny_agit
```

### 2️⃣ 의존성 설치

```bash
npm install
```

### 3️⃣ 환경 변수 설정

`.env.local` 파일을 생성하고 다음 정보를 입력하세요:

```env
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
NEXT_PUBLIC_KAKAO_MAP_KEY=your_kakao_map_key
```

> 💡 **API 키 발급 방법**: [API 설정 가이드](docs/API_SETUP.md) 참고

### 4️⃣ 개발 서버 실행

```bash
npm run dev
```

브라우저에서 [http://localhost:3000](http://localhost:3000) 접속

---

## 🎮 사용 가이드

### 처음 시작하기

0. **🔐 로그인/회원가입**
   - 이메일 또는 Google 계정으로 가입
   - 로그인 후 모든 기능 이용 가능

1. **🗺️ 지도 탐색**
   - 현재 위치 주변 흡연구역 자동 표시
   - 마커 클릭으로 상세 정보 확인

2. **🔍 검색 기능**
   - 아지트 이름이나 주소로 검색
   - 실시간 검색 결과 표시

### 커뮤니티 참여

3. **🥕 아지트 제보**
   - 새로운 흡연구역 발견 시 제보
   - 위치, 편의시설 정보 입력
   - 3명 이상 제보 시 지도에 표시

4. **⭐ 리뷰 작성**
   - 청결도, 이용 가능성 평가
   - 솔직한 코멘트 공유
   - 다른 사용자에게 도움 제공

### 관리자 기능

5. **🛠️ CSV 동기화** (`/admin/csv-sync`)
   - CSV 파일 업로드
   - 컬럼 매핑 (시설명, 주소, 위도, 경도 등)
   - 데이터 출처 및 등록일 설정
   - 자동 중복 체크 및 날짜 업데이트

---

## 🎨 브랜드 아이덴티티

### 컬러 팔레트

| 컬러 | 샘플 | 용도 |
|------|------|------|
| **Purple** | ![#5B26A8](https://img.shields.io/badge/-5B26A8-5B26A8?style=flat-square&logoColor=white) | Primary, 브랜드 메인 컬러 |
| **Black** | ![#000000](https://img.shields.io/badge/-000000-000000?style=flat-square&logoColor=white) | Background, 배경 |
| **Gold** | ![#F9A825](https://img.shields.io/badge/-F9A825-F9A825?style=flat-square&logoColor=white) | Accent, 강조 및 CTA |
| **White** | ![#FFFFFF](https://img.shields.io/badge/-FFFFFF-FFFFFF?style=flat-square&logoColor=black) | Text, 텍스트 |
| **Gray** | ![#9E9E9E](https://img.shields.io/badge/-9E9E9E-9E9E9E?style=flat-square&logoColor=white) | Secondary Text |

### 디자인 철학

- **친근하고 유쾌하게**: 딱딱하지 않은 커뮤니티 분위기
- **직관적이고 명확하게**: 필요한 정보를 빠르게 전달
- **긍정적이고 격려하는**: 사용자의 기여를 응원

### 브랜드 가치

**1. 공유 (Share)**
내가 아는 좋은 장소를 다른 사람들과 나눕니다.

**2. 신뢰 (Trust)**
실제 사용자들의 리뷰와 평가로 만드는 신뢰.

**3. 보상 (Reward)**
기여한 만큼 돌려받는 포인트 시스템.

**4. 편의 (Convenience)**
직관적인 지도 기반 인터페이스.

---

## 📊 데이터베이스 구조

### 테이블 구성

- **users**: 사용자 정보 (Supabase Auth 연동)
  - 닉네임, 포인트, 랭크
- **smoking_areas**: 흡연구역 위치 및 정보
  - 공공데이터 플래그 (`is_public_data`)
  - 데이터 출처 (`public_data_source`)
  - 업데이트 시점 (`public_data_updated_at`)
  - 검증 횟수 (`verification_count`)
- **reviews**: 리뷰 (청결도, 이용가능 여부, 코멘트)
- **favorites**: 즐겨찾기

> 📖 자세한 스키마는 [lib/schema.sql](lib/schema.sql) 참고
>
> ⚙️ 초기 설정: Supabase SQL Editor에서 [lib/schema.sql](lib/schema.sql) 실행 후 [lib/find_nearby_function.sql](lib/find_nearby_function.sql) 실행

---

## 🌈 bunnyAgit의 차별점

| Before | After |
|--------|-------|
| 😰 흡연구역 찾아 헤맴 | 😊 앱으로 빠르게 찾기 |
| 😞 정보 없어서 불안 | 😄 리뷰로 미리 확인 |
| 😣 혼자만 아는 정보 | 🤝 모두와 공유하는 지식 |
| 😐 의미 없는 발품 | 🎁 포인트로 보상받기 |
| 🤔 정보 신뢰도 의심 | 🏢 공공데이터 + 커뮤니티 검증 |

---

## 📚 문서

- 📘 [API 설정 가이드](docs/API_SETUP.md) - Supabase, Kakao Maps 설정
- 📗 [기능 명세서](docs/FEATURES.md) - 상세 기능 설명
- 📕 [데이터베이스 구조](docs/DATABASE.md) - 스키마 및 관계
- 📙 [프로젝트 구조](docs/PROJECT_STRUCTURE.md) - 디렉토리 구조

---

## 🙏 감사의 말

이 프로젝트는 [Amazon Q Developer](https://aws.amazon.com/q/)의 **Vibe Coding** 기능을 활용하여 개발되었습니다.

Vibe Coding을 통해 아이디어부터 완성까지 빠르게 구현할 수 있었으며, 개발 과정에서 많은 시간을 절약할 수 있었습니다.

이후 유지보수와 개선 작업에는 [Claude Code](https://claude.com/claude-code)를 활용했습니다.

---

## 🛠️ 개선 이력

### Claude Code로 진행한 개선 (2026-12)

**제보 검증 로직 버그 수정**
- 동일 장소 판단 반경 수정: `5m` → `20m`
  - 기존 5m는 지도 탭·GPS 오차보다 작아 같은 장소도 매번 새 장소로 등록되어 3회 검증에 도달하기 어려웠음
- `find_nearby_areas` 함수의 부동소수 오차 대응
  - 기존 좌표와 같은 좌표로 제보하면 `acos()` 인자가 1을 미세하게 넘어 `input is out of range` 에러 발생
  - `LEAST(1, GREATEST(-1, ...))`로 범위를 보정
- 제보 처리 에러 처리 추가
  - 근처 장소 조회 실패를 "근처 장소 없음"으로 처리해 중복 장소가 생성되던 문제 수정
  - 조회·등록·수정 실패 시 제보를 중단하고 재시도 안내

**DB 스크립트 정리**
- 구버전 저장소에만 있던 `lib/find_nearby_function.sql`을 이관
- `schema.sql`에 누락된 `idx_area_reports_area` 인덱스 추가
- 초기 설정 순서(schema.sql → find_nearby_function.sql) 문서화

---

## 📝 라이선스

MIT License - 자유롭게 사용하세요!

자세한 내용은 [LICENSE](LICENSE) 파일을 참고하세요.

---

## 👤 개발자

**haileysunn**

- GitHub: [@haileysunn](https://github.com/haileysunn)
- Email: haileysunn.o3o@gmail.com

---

## 🐰 우리의 비전

**"모든 길 위에 편안한 아지트를"**

bunnyAgit은 단순한 앱을 넘어, 흡연자들의 일상을 더 나은 방향으로 바꾸는 **라이프스타일 플랫폼**으로 성장합니다. 

서로 도우며 함께 만들어가는 커뮤니티, 그 중심에 여러분이 있습니다.

---

<div align="center">
  
  **⭐ 이 프로젝트가 마음에 드셨나요? Star를 눌러주세요! ⭐**
  
  **함께 만드는 우리만의 아지트 🐰🥕**
  
  [🚀 시작하기](#-시작하기) | [📖 문서 보기](#-문서) | [🤝 기여하기](#-기여하기)
  
</div>
