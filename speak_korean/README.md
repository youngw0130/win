# 스픽 (Speak Korean) - 외국인 노동자를 위한 한국어 학습 앱

## 📱 프로젝트 소개

**스픽**은 외국인 노동자들이 한국어를 효과적으로 학습할 수 있도록 도와주는 Flutter 기반 모바일 애플리케이션입니다. 특히 공장이나 현장에서 사용되는 직장용어와 지역 사투리를 중점적으로 다루어 실무에서 바로 활용할 수 있는 실용적인 한국어 학습을 제공합니다.

## 🎯 주요 기능

### 1. **직장용어 학습**
- 공장 현장에서 자주 사용되는 지시어와 표현
- 안전 관련 용어와 주의사항
- 업무 상황별 대화 예시

### 2. **지역 사투리 학습**
- 부산, 대구, 광주 등 주요 지역 사투리
- 표준어와의 비교 학습
- 지역별 문화적 맥락 설명

### 3. **단계별 학습 시스템**
- 레벨별 난이도 조절
- 포인트 시스템을 통한 학습 동기 부여
- 진행률 추적 및 성취도 표시

### 4. **다양한 학습 콘텐츠**
- 어휘 학습
- 대화 연습
- 문법 설명
- 퀴즈 및 연습 문제

### 5. **다국어 지원**
- 한국어, 영어, 베트남어, 태국어, 인도네시아어 지원
- 사용자 모국어로 설명 제공

## 🏗️ 기술 스택

- **프레임워크**: Flutter 3.8+
- **언어**: Dart
- **상태 관리**: Provider
- **네비게이션**: Go Router
- **로컬 저장소**: Shared Preferences
- **오디오 재생**: Audio Players
- **HTTP 통신**: HTTP Package
- **UI 컴포넌트**: Flutter SVG, Lottie

## 📱 앱 구조

```
lib/
├── main.dart                 # 앱 진입점
├── providers/                # 상태 관리
│   └── app_provider.dart    # 앱 전역 상태
├── models/                   # 데이터 모델
│   └── lesson.dart          # 레슨 및 콘텐츠 모델
├── screens/                  # 화면
│   ├── home_screen.dart     # 홈 화면
│   ├── lesson_screen.dart   # 레슨 학습 화면
│   ├── practice_screen.dart # 연습 문제 화면
│   └── profile_screen.dart  # 프로필 및 설정 화면
├── widgets/                  # 재사용 가능한 위젯
│   ├── lesson_card.dart     # 레슨 카드
│   ├── category_card.dart   # 카테고리 카드
│   ├── lesson_content_widget.dart # 레슨 콘텐츠
│   └── practice_card.dart   # 연습 문제 카드
├── utils/                    # 유틸리티
│   └── app_theme.dart       # 앱 테마 설정
└── services/                 # 서비스 (향후 확장)
```

## 🚀 시작하기

### 1. 환경 설정
```bash
# Flutter SDK 설치 (3.8+ 버전 필요)
flutter --version

# 프로젝트 클론
git clone [repository-url]
cd speak_korean
```

### 2. 의존성 설치
```bash
flutter pub get
```

### 3. 앱 실행
```bash
# iOS 시뮬레이터
flutter run -d ios

# Android 에뮬레이터
flutter run -d android

# 웹 브라우저
flutter run -d chrome
```

## 📚 사용법

### 1. **홈 화면**
- 학습 카테고리 선택
- 추천 레슨 확인
- 현재 레벨과 포인트 확인

### 2. **레슨 학습**
- 한국어 텍스트 읽기
- 번역 확인
- 오디오 발음 듣기
- 연습 문제 풀기

### 3. **연습 문제**
- 배운 내용 복습
- 퀴즈 풀이
- 점수 확인 및 등급 산정

### 4. **프로필 관리**
- 언어 설정 변경
- 다크 모드 토글
- 학습 통계 확인
- 도움말 및 앱 정보

## 🎨 UI/UX 특징

- **직관적인 디자인**: 외국인 사용자를 고려한 명확한 UI
- **반응형 레이아웃**: 다양한 화면 크기에 최적화
- **접근성**: 큰 폰트와 명확한 색상 대비
- **다국어 지원**: 사용자 모국어로 인터페이스 제공
- **다크 모드**: 눈의 피로를 줄이는 다크 테마 지원

## 🔮 향후 개발 계획

### Phase 1 (현재)
- [x] 기본 학습 기능
- [x] 연습 문제 시스템
- [x] 다국어 지원
- [x] 기본 UI/UX

### Phase 2
- [ ] 오디오 재생 기능 구현
- [ ] 사용자 인증 시스템
- [ ] 클라우드 동기화
- [ ] 개인화된 학습 경로

### Phase 3
- [ ] AI 기반 발음 평가
- [ ] 실시간 채팅 튜터링
- [ ] 커뮤니티 기능
- [ ] 학습 데이터 분석

## 🤝 기여하기

이 프로젝트는 외국인 노동자들의 한국어 학습을 돕기 위한 오픈소스 프로젝트입니다. 기여를 환영합니다!

### 기여 방법
1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 라이선스

이 프로젝트는 MIT 라이선스 하에 배포됩니다. 자세한 내용은 [LICENSE](LICENSE) 파일을 참조하세요.

## 📞 문의 및 지원

- **이슈 리포트**: [GitHub Issues](https://github.com/your-username/speak_korean/issues)
- **기능 제안**: [GitHub Discussions](https://github.com/your-username/speak_korean/discussions)
- **이메일**: [your-email@example.com]

## 🙏 감사의 말

이 프로젝트는 다음과 같은 분들의 도움으로 만들어졌습니다:
- Flutter 개발자 커뮤니티
- 한국어 교육 전문가들
- 외국인 노동자 지원 단체
- 오픈소스 기여자들

---

**스픽**과 함께 한국어를 배우고, 더 나은 한국 생활을 만들어가세요! 🇰🇷✨
