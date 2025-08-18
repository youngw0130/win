import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  bool _isOnboardingCompleted = false;
  String _selectedLanguage = 'ko';
  String _selectedIndustry = 'construction'; // 건설업
  List<String> _selectedDailyCategories = ['medical']; // 의료건강 기본 선택
  String _selectedJob = 'painting'; // 도장
  String _selectedDialect = 'gyeongsang'; // 경상도
  String _selectedLevel = 'beginner'; // 초심자
  
  bool get isDarkMode => _isDarkMode;
  bool get isOnboardingCompleted => _isOnboardingCompleted;
  String get selectedLanguage => _selectedLanguage;
  String get selectedIndustry => _selectedIndustry;
  List<String> get selectedDailyCategories => _selectedDailyCategories;
  String get selectedJob => _selectedJob;
  String get selectedDialect => _selectedDialect;
  String get selectedLevel => _selectedLevel;
  
  AppProvider() {
    _loadSettings();
  }
  
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    _isOnboardingCompleted = prefs.getBool('isOnboardingCompleted') ?? false;
    _selectedLanguage = prefs.getString('selectedLanguage') ?? 'ko';
    _selectedIndustry = prefs.getString('selectedIndustry') ?? 'construction';
    _selectedDailyCategories = prefs.getStringList('selectedDailyCategories') ?? ['medical'];
    _selectedJob = prefs.getString('selectedJob') ?? 'painting';
    _selectedDialect = prefs.getString('selectedDialect') ?? 'gyeongsang';
    _selectedLevel = prefs.getString('selectedLevel') ?? 'beginner';
    
    notifyListeners();
  }
  
  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _isDarkMode);
    notifyListeners();
  }
  
  Future<void> setOnboardingCompleted() async {
    _isOnboardingCompleted = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isOnboardingCompleted', true);
    notifyListeners();
  }
  
  Future<void> setSelectedLanguage(String language) async {
    _selectedLanguage = language;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedLanguage', language);
    notifyListeners();
    
    // 언어 변경 시 즉시 모든 텍스트 업데이트
    _updateAllTexts();
  }
  
  void _updateAllTexts() {
    // 언어 변경 시 모든 텍스트를 즉시 업데이트
    notifyListeners();
  }
  
  Future<void> setSelectedIndustry(String industry) async {
    _selectedIndustry = industry;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedIndustry', industry);
    notifyListeners();
  }
  
  Future<void> setSelectedDailyCategories(List<String> categories) async {
    _selectedDailyCategories = categories;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('selectedDailyCategories', categories);
    notifyListeners();
  }
  
  Future<void> setSelectedJob(String job) async {
    _selectedJob = job;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedJob', job);
    notifyListeners();
  }
  
  Future<void> setSelectedDialect(String dialect) async {
    _selectedDialect = dialect;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedDialect', dialect);
    notifyListeners();
  }
  
  Future<void> setSelectedLevel(String level) async {
    _selectedLevel = level;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedLevel', level);
    notifyListeners();
  }
  
  // 언어별 텍스트 반환
  String getText(String key) {
    switch (_selectedLanguage) {
      case 'ko':
        return _getKoreanText(key);
      case 'en':
        return _getEnglishText(key);
      case 'vi':
        return _getVietnameseText(key);
      case 'th':
        return _getThaiText(key);
      case 'id':
        return _getIndonesianText(key);
      default:
        return _getKoreanText(key);
    }
  }
  
  // 언어별 프롬프트 반환
  String getPrompt(String key) {
    switch (_selectedLanguage) {
      case 'ko':
        return _getKoreanPrompt(key);
      case 'en':
        return _getEnglishPrompt(key);
      case 'vi':
        return _getVietnamesePrompt(key);
      case 'th':
        return _getThaiPrompt(key);
      case 'id':
        return _getIndonesianPrompt(key);
      default:
        return _getKoreanPrompt(key);
    }
  }
  
  // 언어별 학습용 용어 반환
  List<Map<String, String>> getLearningWords() {
    switch (_selectedLanguage) {
      case 'ko':
        return _getKoreanWords();
      case 'en':
        return _getEnglishWords();
      case 'vi':
        return _getVietnameseWords();
      case 'th':
        return _getThaiWords();
      case 'id':
        return _getIndonesianWords();
      default:
        return _getKoreanWords();
    }
  }
  
  // 한국어 대사 반환 (""로 묶인 부분)
  String getKoreanScript(String key) {
    switch (key) {
      case 'script_1':
        return '안녕하세요! 오늘은 캐나다에서 온 소식이 있어요. 첫 번째 문장부터 시작해볼까요?';
      case 'script_2':
        return '캐나다는 이번 주에 더 따뜻한 날씨를 경험하고 있어요. 따라해보세요.';
      case 'script_3':
        return '훌륭해요! 다음 문장은 이거예요: 많은 사람들이 야외 활동을 즐기고 있어요. 따라해보세요.';
      case 'script_4':
        return '정말 잘했어요! 이제 마지막 문장이에요: 날씨가 좋아서 모두가 행복해요. 따라해보세요.';
      case 'script_5':
        return '완벽해요! 오늘 연습을 모두 마쳤어요. 정말 잘했어요!';
      default:
        return key;
    }
  }
  
  // 설정 언어 프롬프트 반환 ("" 외의 부분)
  String getScriptPrompt(String key) {
    switch (_selectedLanguage) {
      case 'ko':
        return _getKoreanScriptPrompt(key);
      case 'en':
        return _getEnglishScriptPrompt(key);
      case 'vi':
        return _getVietnameseScriptPrompt(key);
      case 'th':
        return _getThaiScriptPrompt(key);
      case 'id':
        return _getIndonesianScriptPrompt(key);
      default:
        return _getKoreanScriptPrompt(key);
    }
  }
  
  // 한국어 스크립트 프롬프트
  String _getKoreanScriptPrompt(String key) {
    switch (key) {
      case 'script_1':
        return 'Hello! Today, I have some news from Canada. Let\'s start with the first sentence.';
      case 'script_2':
        return 'Canada is experiencing warmer temperatures this week. Please repeat after me.';
      case 'script_3':
        return 'Great! The next sentence is: Many people are enjoying outdoor activities. Please repeat after me.';
      case 'script_4':
        return 'Excellent! Now the final sentence: The weather is nice, so everyone is happy. Please repeat after me.';
      case 'script_5':
        return 'Perfect! You\'ve completed all the practice for today. Well done!';
      default:
        return key;
    }
  }
  
  // 영어 스크립트 프롬프트
  String _getEnglishScriptPrompt(String key) {
    switch (key) {
      case 'script_1':
        return 'Hello! Today, I have some news from Canada. Let\'s start with the first sentence.';
      case 'script_2':
        return 'Canada is experiencing warmer temperatures this week. Please repeat after me.';
      case 'script_3':
        return 'Great! The next sentence is: Many people are enjoying outdoor activities. Please repeat after me.';
      case 'script_4':
        return 'Excellent! Now the final sentence: The weather is nice, so everyone is happy. Please repeat after me.';
      case 'script_5':
        return 'Perfect! You\'ve completed all the practice for today. Well done!';
      default:
        return key;
    }
  }
  
  // 베트남어 스크립트 프롬프트
  String _getVietnameseScriptPrompt(String key) {
    switch (key) {
      case 'script_1':
        return 'Xin chào! Hôm nay tôi có một số tin tức từ Canada. Hãy bắt đầu với câu đầu tiên.';
      case 'script_2':
        return 'Canada đang trải qua nhiệt độ ấm hơn trong tuần này. Hãy lặp lại theo tôi.';
      case 'script_3':
        return 'Tuyệt vời! Câu tiếp theo là: Nhiều người đang tận hưởng các hoạt động ngoài trời. Hãy lặp lại theo tôi.';
      case 'script_4':
        return 'Xuất sắc! Bây giờ là câu cuối cùng: Thời tiết đẹp nên mọi người đều hạnh phúc. Hãy lặp lại theo tôi.';
      case 'script_5':
        return 'Hoàn hảo! Bạn đã hoàn thành tất cả bài tập cho hôm nay. Làm rất tốt!';
      default:
        return key;
    }
  }
  
  // 태국어 스크립트 프롬프트
  String _getThaiScriptPrompt(String key) {
    switch (key) {
      case 'script_1':
        return 'สวัสดี! วันนี้ฉันมีข่าวจากแคนาดา มาเริ่มต้นด้วยประโยคแรกกันเถอะ';
      case 'script_2':
        return 'แคนาดากำลังประสบกับอุณหภูมิที่อุ่นขึ้นในสัปดาห์นี้ กรุณาพูดตามฉัน';
      case 'script_3':
        return 'เยี่ยม! ประโยคถัดไปคือ: หลายคนกำลังเพลิดเพลินกับกิจกรรมกลางแจ้ง กรุณาพูดตามฉัน';
      case 'script_4':
        return 'ยอดเยี่ยม! ตอนนี้เป็นประโยคสุดท้าย: อากาศดีดังนั้นทุกคนจึงมีความสุข กรุณาพูดตามฉัน';
      case 'script_5':
        return 'สมบูรณ์แบบ! คุณได้เสร็จสิ้นการฝึกฝนทั้งหมดสำหรับวันนี้แล้ว ทำได้ดีมาก!';
      default:
        return key;
    }
  }
  
  // 인도네시아어 스크립트 프롬프트
  String _getIndonesianScriptPrompt(String key) {
    switch (key) {
      case 'script_1':
        return 'Halo! Hari ini saya punya berita dari Kanada. Mari kita mulai dengan kalimat pertama.';
      case 'script_2':
        return 'Kanada mengalami suhu yang lebih hangat minggu ini. Silakan ulangi setelah saya.';
      case 'script_3':
        return 'Bagus! Kalimat berikutnya adalah: Banyak orang menikmati aktivitas luar ruangan. Silakan ulangi setelah saya.';
      case 'script_4':
        return 'Luar biasa! Sekarang kalimat terakhir: Cuacanya bagus, jadi semua orang bahagia. Silakan ulangi setelah saya.';
      case 'script_5':
        return 'Sempurna! Anda telah menyelesaikan semua latihan untuk hari ini. Kerja bagus!';
      default:
        return key;
    }
  }
  
  String _getKoreanText(String key) {
    switch (key) {
      case 'app_title':
        return '스픽 - 한국어 학습';
      case 'welcome':
        return '환영합니다!';
      case 'select_language':
        return '언어를 선택하세요';
      case 'select_category':
        return '학습 분야를 선택하세요';
      case 'workplace':
        return '업종용어';
      case 'daily':
        return '생활용어';
      case 'select_industry':
        return '업종을 선택하세요';
      case 'construction':
        return '건설업';
      case 'select_job':
        return '직종을 선택하세요';
      case 'painting':
        return '도장';
      case 'select_dialect':
        return '상사의 사투리를 선택하세요';
      case 'gyeongsang':
        return '경상도';
      case 'select_level':
        return '학습 능력을 선택하세요';
      case 'beginner':
        return '초심자';
      case 'start_learning':
        return '학습 시작하기';
      case 'main_screen':
        return '메인 화면';
      case 'study':
        return '학습하기';
      case 'vocabulary':
        return '단어장';
      case 'welcome_message':
        return '환영합니다!';
      case 'study_start_message':
        return '지금 학습을 시작해보세요!';
      case 'current_settings':
        return '현재 설정';
      case 'language':
        return '언어';
      case 'industry':
        return '업종';
      case 'job':
        return '직종';
      case 'dialect':
        return '사투리';
      case 'level':
        return '수준';
      case 'daily_categories':
        return '생활용어';
      case 'ai_conversation_description':
        return 'AI와 대화하며 발음 연습하기';
      case 'vocabulary_description':
        return '학습한 단어들을 모아보기';
      case 'previous':
        return '이전';
      case 'next':
        return '다음';
      case 'select_language_description':
        return '서비스를 이용할 언어를 선택해주세요';
      case 'select_industry_description':
        return '현재 일하고 있는 업종을 선택해주세요';
      case 'agriculture':
        return '농축산업';
      case 'fishing':
        return '어업';
      case 'manufacturing':
        return '제조업';
      case 'select_daily_categories':
        return '생활용어 선택';
      case 'select_daily_categories_description':
        return '일상생활에서 자주 사용하는 용어를 선택해주세요\n(중복 선택 가능)';
      case 'medical':
        return '의료건강';
      case 'admin':
        return '행정공공 서비스';
      case 'culture':
        return '문화여가';
      case 'finance':
        return '금융소비';
      case 'transport':
        return '교통이동';
      case 'select_job_description':
        return '현재 일하고 있는 직종을 선택해주세요';
      case 'formwork':
        return '형틀목공';
      case 'plumbing':
        return '건축배관';
      case 'carpentry':
        return '건축목공';
      case 'rebar':
        return '철근';
      case 'scaffolding':
        return '비계';
      case 'stonework':
        return '석공';
      case 'bricklaying':
        return '조적';
      case 'tiling':
        return '타일';
      case 'concrete':
        return '콘크리트';
      case 'select_dialect_description':
        return '상사가 사용하는 사투리를 선택해주세요';
      case 'standard':
        return '표준어';
      case 'gyeonggi':
        return '경기도';
      case 'gangwon':
        return '강원도';
      case 'jeolla':
        return '전라도';
      case 'western_gyeongnam':
        return '서부경남';
      case 'chungcheong':
        return '충청도';
      case 'jeju':
        return '제주도';
      case 'region_standard':
        return '표준 한국어';
      case 'region_gyeonggi':
        return '경기도 지역';
      case 'region_gangwon':
        return '강원도 지역';
      case 'region_jeolla':
        return '전라도 지역';
      case 'region_western_gyeongnam':
        return '서부 경상남도 지역';
      case 'region_gyeongsang':
        return '경상도 지역';
      case 'region_chungcheong':
        return '충청도 지역';
      case 'region_jeju':
        return '제주도 지역';
      case 'select_level_description':
        return '현재 한국어 학습 수준을 선택해주세요';
      case 'elementary':
        return '초급';
      case 'intermediate':
        return '중급';
      case 'advanced':
        return '고급';
      case 'expert':
        return '전문가';
      case 'beginner_description':
        return '처음 배우는 단계';
      case 'elementary_description':
        return '기초 단계';
      case 'intermediate_description':
        return '중간 단계';
      case 'advanced_description':
        return '고급 단계';
      case 'expert_description':
        return '전문가 단계';
      default:
        return key;
    }
  }
  
  String _getEnglishText(String key) {
    switch (key) {
      case 'app_title':
        return 'Speak - Korean Learning';
      case 'welcome':
        return 'Welcome!';
      case 'select_language':
        return 'Select Language';
      case 'select_category':
        return 'Select Learning Field';
      case 'workplace':
        return 'Workplace Terms';
      case 'daily':
        return 'Daily Life Terms';
      case 'select_industry':
        return 'Select Industry';
      case 'construction':
        return 'Construction';
      case 'select_job':
        return 'Select Job Type';
      case 'painting':
        return 'Painting';
      case 'select_dialect':
        return 'Select Supervisor\'s Dialect';
      case 'gyeongsang':
        return 'Gyeongsang Province';
      case 'select_level':
        return 'Select Learning Level';
      case 'beginner':
        return 'Beginner';
      case 'start_learning':
        return 'Start Learning';
      case 'main_screen':
        return 'Main Screen';
      case 'study':
        return 'Study';
      case 'vocabulary':
        return 'Vocabulary';
      case 'welcome_message':
        return 'Welcome!';
      case 'study_start_message':
        return 'Start learning now!';
      case 'current_settings':
        return 'Current Settings';
      case 'language':
        return 'Language';
      case 'industry':
        return 'Industry';
      case 'job':
        return 'Job';
      case 'dialect':
        return 'Dialect';
      case 'level':
        return 'Level';
      case 'daily_categories':
        return 'Daily Categories';
      case 'ai_conversation_description':
        return 'Practice pronunciation with AI conversation';
      case 'vocabulary_description':
        return 'View learned words';
      case 'previous':
        return 'Previous';
      case 'next':
        return 'Next';
      case 'select_language_description':
        return 'Please select the language to use';
      case 'select_industry_description':
        return 'Please select your current industry';
      case 'agriculture':
        return 'Agriculture & Livestock';
      case 'fishing':
        return 'Fishing';
      case 'manufacturing':
        return 'Manufacturing';
      case 'select_daily_categories':
        return 'Select Daily Life Terms';
      case 'select_daily_categories_description':
        return 'Select terms you use in daily life (multiple selection)';
      case 'medical':
        return 'Health & Medical';
      case 'admin':
        return 'Administration & Public Services';
      case 'culture':
        return 'Culture & Leisure';
      case 'finance':
        return 'Finance & Consumer';
      case 'transport':
        return 'Transportation & Mobility';
      case 'select_job_description':
        return 'Please select your current job type';
      case 'formwork':
        return 'Formwork Carpentry';
      case 'plumbing':
        return 'Building Plumbing';
      case 'carpentry':
        return 'Building Carpentry';
      case 'rebar':
        return 'Rebar Work';
      case 'scaffolding':
        return 'Scaffolding';
      case 'stonework':
        return 'Stonework';
      case 'bricklaying':
        return 'Bricklaying';
      case 'tiling':
        return 'Tiling';
      case 'concrete':
        return 'Concrete';
      case 'select_dialect_description':
        return 'Please select the dialect your supervisor uses';
      case 'standard':
        return 'Standard Korean';
      case 'gyeonggi':
        return 'Gyeonggi';
      case 'gangwon':
        return 'Gangwon';
      case 'jeolla':
        return 'Jeolla';
      case 'western_gyeongnam':
        return 'Western Gyeongnam';
      case 'chungcheong':
        return 'Chungcheong';
      case 'jeju':
        return 'Jeju';
      case 'region_standard':
        return 'Standard Korean';
      case 'region_gyeonggi':
        return 'Gyeonggi region';
      case 'region_gangwon':
        return 'Gangwon region';
      case 'region_jeolla':
        return 'Jeolla region';
      case 'region_western_gyeongnam':
        return 'Western Gyeongsangnam-do region';
      case 'region_gyeongsang':
        return 'Gyeongsang region';
      case 'region_chungcheong':
        return 'Chungcheong region';
      case 'region_jeju':
        return 'Jeju region';
      case 'select_level_description':
        return 'Please select your current Korean learning level';
      case 'elementary':
        return 'Elementary';
      case 'intermediate':
        return 'Intermediate';
      case 'advanced':
        return 'Advanced';
      case 'expert':
        return 'Expert';
      case 'beginner_description':
        return 'For absolute beginners';
      case 'elementary_description':
        return 'Basic level';
      case 'intermediate_description':
        return 'Intermediate level';
      case 'advanced_description':
        return 'Advanced level';
      case 'expert_description':
        return 'Expert level';
      default:
        return key;
    }
  }
  
  String _getVietnameseText(String key) {
    switch (key) {
      case 'app_title':
        return 'Speak - Học tiếng Hàn';
      case 'welcome':
        return 'Chào mừng!';
      case 'select_language':
        return 'Chọn ngôn ngữ';
      case 'select_category':
        return 'Chọn lĩnh vực học tập';
      case 'workplace':
        return 'Từ vựng nơi làm việc';
      case 'daily':
        return 'Từ vựng cuộc sống hàng ngày';
      case 'select_industry':
        return 'Chọn ngành nghề';
      case 'construction':
        return 'Xây dựng';
      case 'select_job':
        return 'Chọn loại công việc';
      case 'painting':
        return 'Sơn';
      case 'select_dialect':
        return 'Chọn phương ngữ của sếp';
      case 'gyeongsang':
        return 'Tỉnh Gyeongsang';
      case 'select_level':
        return 'Chọn trình độ học tập';
      case 'beginner':
        return 'Người mới bắt đầu';
      case 'start_learning':
        return 'Bắt đầu học';
      case 'main_screen':
        return 'Màn hình chính';
      case 'study':
        return 'Học tập';
      case 'vocabulary':
        return 'Từ vựng';
      case 'welcome_message':
        return 'Chào mừng!';
      case 'study_start_message':
        return 'Bắt đầu học ngay!';
      case 'current_settings':
        return 'Cài đặt hiện tại';
      case 'language':
        return 'Ngôn ngữ';
      case 'industry':
        return 'Ngành nghề';
      case 'job':
        return 'Công việc';
      case 'dialect':
        return 'Phương ngữ';
      case 'level':
        return 'Cấp độ';
      case 'daily_categories':
        return 'Các danh mục cuộc sống hàng ngày';
      case 'ai_conversation_description':
        return 'Luyện phát âm với cuộc trò chuyện AI';
      case 'vocabulary_description':
        return 'Xem các từ đã học';
      case 'previous':
        return 'Trước';
      case 'next':
        return 'Tiếp theo';
      case 'select_language_description':
        return 'Vui lòng chọn ngôn ngữ sử dụng';
      case 'select_industry_description':
        return 'Vui lòng chọn ngành bạn đang làm';
      case 'agriculture':
        return 'Nông nghiệp & Chăn nuôi';
      case 'fishing':
        return 'Ngư nghiệp';
      case 'manufacturing':
        return 'Sản xuất';
      case 'select_daily_categories':
        return 'Chọn từ vựng đời sống';
      case 'select_daily_categories_description':
        return 'Chọn các thuật ngữ sử dụng hằng ngày (có thể chọn nhiều)';
      case 'medical':
        return 'Y tế & Sức khỏe';
      case 'admin':
        return 'Hành chính & Dịch vụ công';
      case 'culture':
        return 'Văn hóa & Giải trí';
      case 'finance':
        return 'Tài chính & Tiêu dùng';
      case 'transport':
        return 'Giao thông & Di chuyển';
      case 'select_job_description':
        return 'Vui lòng chọn loại công việc hiện tại';
      case 'formwork':
        return 'Cốp pha';
      case 'plumbing':
        return 'Hệ thống ống nước xây dựng';
      case 'carpentry':
        return 'Mộc xây dựng';
      case 'rebar':
        return 'Cốt thép';
      case 'scaffolding':
        return 'Giàn giáo';
      case 'stonework':
        return 'Đá';
      case 'bricklaying':
        return 'Xây gạch';
      case 'tiling':
        return 'Ốp lát';
      case 'concrete':
        return 'Bê tông';
      case 'select_dialect_description':
        return 'Vui lòng chọn phương ngữ sếp của bạn sử dụng';
      case 'standard':
        return 'Tiếng Hàn chuẩn';
      case 'gyeonggi':
        return 'Gyeonggi';
      case 'gangwon':
        return 'Gangwon';
      case 'jeolla':
        return 'Jeolla';
      case 'western_gyeongnam':
        return 'Tây Gyeongnam';
      case 'chungcheong':
        return 'Chungcheong';
      case 'jeju':
        return 'Jeju';
      case 'region_standard':
        return 'Tiếng Hàn chuẩn';
      case 'region_gyeonggi':
        return 'Khu vực Gyeonggi';
      case 'region_gangwon':
        return 'Khu vực Gangwon';
      case 'region_jeolla':
        return 'Khu vực Jeolla';
      case 'region_western_gyeongnam':
        return 'Khu vực tây Gyeongsangnam-do';
      case 'region_gyeongsang':
        return 'Khu vực Gyeongsang';
      case 'region_chungcheong':
        return 'Khu vực Chungcheong';
      case 'region_jeju':
        return 'Khu vực Jeju';
      case 'select_level_description':
        return 'Vui lòng chọn trình độ học tiếng Hàn hiện tại';
      case 'elementary':
        return 'Sơ cấp';
      case 'intermediate':
        return 'Trung cấp';
      case 'advanced':
        return 'Cao cấp';
      case 'expert':
        return 'Chuyên gia';
      case 'beginner_description':
        return 'Dành cho người mới bắt đầu';
      case 'elementary_description':
        return 'Trình độ cơ bản';
      case 'intermediate_description':
        return 'Trình độ trung cấp';
      case 'advanced_description':
        return 'Trình độ cao cấp';
      case 'expert_description':
        return 'Trình độ chuyên gia';
      default:
        return key;
    }
  }
  
  String _getThaiText(String key) {
    switch (key) {
      case 'app_title':
        return 'Speak - เรียนภาษาเกาหลี';
      case 'welcome':
        return 'ยินดีต้อนรับ!';
      case 'select_language':
        return 'เลือกภาษา';
      case 'select_category':
        return 'เลือกสาขาการเรียนรู้';
      case 'workplace':
        return 'คำศัพท์ที่ทำงาน';
      case 'daily':
        return 'คำศัพท์ชีวิตประจำวัน';
      case 'select_industry':
        return 'เลือกอุตสาหกรรม';
      case 'construction':
        return 'การก่อสร้าง';
      case 'select_job':
        return 'เลือกประเภทงาน';
      case 'painting':
        return 'การทาสี';
      case 'select_dialect':
        return 'เลือกสำเนียงของหัวหน้า';
      case 'gyeongsang':
        return 'จังหวัดคยองซัง';
      case 'select_level':
        return 'เลือกระดับการเรียนรู้';
      case 'beginner':
        return 'ผู้เริ่มต้น';
      case 'start_learning':
        return 'เริ่มเรียน';
      case 'main_screen':
        return 'หน้าหลัก';
      case 'study':
        return 'เรียน';
      case 'vocabulary':
        return 'คำศัพท์';
      case 'welcome_message':
        return 'ยินดีต้อนรับ!';
      case 'study_start_message':
        return 'เริ่มเรียนเลย!';
      case 'current_settings':
        return 'การตั้งค่าปัจจุบัน';
      case 'language':
        return 'ภาษา';
      case 'industry':
        return 'อุตสาหกรรม';
      case 'job':
        return 'งาน';
      case 'dialect':
        return 'สำเนียง';
      case 'level':
        return 'ระดับ';
      case 'daily_categories':
        return 'หมวดหมู่ชีวิตประจำวัน';
      case 'ai_conversation_description':
        return 'ฝึกการออกเสียงกับ AI สนทนา';
      case 'vocabulary_description':
        return 'ดูคำศัพท์ที่ได้เรียนรู้';
      case 'previous':
        return 'ก่อนหน้า';
      case 'next':
        return 'ถัดไป';
      case 'select_language_description':
        return 'โปรดเลือกภาษาที่ต้องการใช้';
      case 'select_industry_description':
        return 'โปรดเลือกอุตสาหกรรมที่คุณทำงานอยู่';
      case 'agriculture':
        return 'เกษตรและปศุสัตว์';
      case 'fishing':
        return 'ประมง';
      case 'manufacturing':
        return 'การผลิต';
      case 'select_daily_categories':
        return 'เลือกคำศัพท์ชีวิตประจำวัน';
      case 'select_daily_categories_description':
        return 'เลือกคำที่ใช้ในชีวิตประจำวัน (เลือกได้หลายข้อ)';
      case 'medical':
        return 'สุขภาพและการแพทย์';
      case 'admin':
        return 'การบริหารและบริการสาธารณะ';
      case 'culture':
        return 'วัฒนธรรมและนันทนาการ';
      case 'finance':
        return 'การเงินและการบริโภค';
      case 'transport':
        return 'การขนส่งและการเดินทาง';
      case 'select_job_description':
        return 'โปรดเลือกประเภทงานปัจจุบันของคุณ';
      case 'formwork':
        return 'งานแบบหล่อ';
      case 'plumbing':
        return 'ประปาอาคาร';
      case 'carpentry':
        return 'ช่างไม้ก่อสร้าง';
      case 'rebar':
        return 'เหล็กเสริม';
      case 'scaffolding':
        return 'นั่งร้าน';
      case 'stonework':
        return 'งานหิน';
      case 'bricklaying':
        return 'งานก่ออิฐ';
      case 'tiling':
        return 'ปูกระเบื้อง';
      case 'concrete':
        return 'คอนกรีต';
      case 'select_dialect_description':
        return 'โปรดเลือกสำเนียงที่หัวหน้าของคุณใช้';
      case 'standard':
        return 'ภาษาเกาหลีมาตรฐาน';
      case 'gyeonggi':
        return 'คยองกี';
      case 'gangwon':
        return 'คังวอน';
      case 'jeolla':
        return 'ชอลลา';
      case 'western_gyeongnam':
        return 'กยองนัมฝั่งตะวันตก';
      case 'chungcheong':
        return 'ชุงชอง';
      case 'jeju':
        return 'เชจู';
      case 'region_standard':
        return 'ภาษาเกาหลีมาตรฐาน';
      case 'region_gyeonggi':
        return 'ภูมิภาคคยองกี';
      case 'region_gangwon':
        return 'ภูมิภาคคังวอน';
      case 'region_jeolla':
        return 'ภูมิภาคชอลลา';
      case 'region_western_gyeongnam':
        return 'ภูมิภาคกยองซังนัมโดฝั่งตะวันตก';
      case 'region_gyeongsang':
        return 'ภูมิภาคคยองซัง';
      case 'region_chungcheong':
        return 'ภูมิภาคชุงชอง';
      case 'region_jeju':
        return 'ภูมิภาคเชจู';
      case 'select_level_description':
        return 'โปรดเลือกระดับการเรียนภาษาเกาหลีของคุณ';
      case 'elementary':
        return 'ขั้นต้น';
      case 'intermediate':
        return 'ระดับกลาง';
      case 'advanced':
        return 'ระดับสูง';
      case 'expert':
        return 'ผู้เชี่ยวชาญ';
      case 'beginner_description':
        return 'สำหรับผู้เริ่มต้น';
      case 'elementary_description':
        return 'ระดับพื้นฐาน';
      case 'intermediate_description':
        return 'ระดับกลาง';
      case 'advanced_description':
        return 'ระดับสูง';
      case 'expert_description':
        return 'ระดับผู้เชี่ยวชาญ';
      default:
        return key;
    }
  }
  
  String _getIndonesianText(String key) {
    switch (key) {
      case 'app_title':
        return 'Speak - Belajar Bahasa Korea';
      case 'welcome':
        return 'Selamat datang!';
      case 'select_language':
        return 'Pilih Bahasa';
      case 'select_category':
        return 'Pilih Bidang Pembelajaran';
      case 'workplace':
        return 'Istilah Tempat Kerja';
      case 'daily':
        return 'Istilah Kehidupan Sehari-hari';
      case 'select_industry':
        return 'Pilih Industri';
      case 'construction':
        return 'Konstruksi';
      case 'select_job':
        return 'Pilih Jenis Pekerjaan';
      case 'painting':
        return 'Pengecatan';
      case 'select_dialect':
        return 'Pilih Dialek Supervisor';
      case 'gyeongsang':
        return 'Provinsi Gyeongsang';
      case 'select_level':
        return 'Pilih Tingkat Pembelajaran';
      case 'beginner':
        return 'Pemula';
      case 'start_learning':
        return 'Mulai Belajar';
      case 'main_screen':
        return 'Layar Utama';
      case 'study':
        return 'Belajar';
      case 'vocabulary':
        return 'Kosakata';
      case 'welcome_message':
        return 'Selamat datang!';
      case 'study_start_message':
        return 'Mulai belajar sekarang!';
      case 'current_settings':
        return 'Pengaturan Saat Ini';
      case 'language':
        return 'Bahasa';
      case 'industry':
        return 'Industri';
      case 'job':
        return 'Pekerjaan';
      case 'dialect':
        return 'Dialek';
      case 'level':
        return 'Tingkat';
      case 'daily_categories':
        return 'Kategori Kehidupan Sehari-hari';
      case 'ai_conversation_description':
        return 'Latihan pengucapan dengan percakapan AI';
      case 'vocabulary_description':
        return 'Lihat kata-kata yang telah dipelajari';
      case 'previous':
        return 'Sebelumnya';
      case 'next':
        return 'Berikutnya';
      case 'select_language_description':
        return 'Pilih bahasa yang akan digunakan';
      case 'select_industry_description':
        return 'Silakan pilih industri tempat Anda bekerja';
      case 'agriculture':
        return 'Pertanian & Peternakan';
      case 'fishing':
        return 'Perikanan';
      case 'manufacturing':
        return 'Manufaktur';
      case 'select_daily_categories':
        return 'Pilih Istilah Kehidupan Sehari-hari';
      case 'select_daily_categories_description':
        return 'Pilih istilah yang sering digunakan sehari-hari (bisa pilih banyak)';
      case 'medical':
        return 'Kesehatan & Medis';
      case 'admin':
        return 'Administrasi & Layanan Publik';
      case 'culture':
        return 'Budaya & Rekreasi';
      case 'finance':
        return 'Keuangan & Konsumsi';
      case 'transport':
        return 'Transportasi & Mobilitas';
      case 'select_job_description':
        return 'Silakan pilih jenis pekerjaan Anda saat ini';
      case 'formwork':
        return 'Bekisting';
      case 'plumbing':
        return 'Plumbing Bangunan';
      case 'carpentry':
        return 'Pertukangan Bangunan';
      case 'rebar':
        return 'Besi Tulangan';
      case 'scaffolding':
        return 'Perancah';
      case 'stonework':
        return 'Pekerjaan Batu';
      case 'bricklaying':
        return 'Pemasangan Bata';
      case 'tiling':
        return 'Pemasangan Ubin';
      case 'concrete':
        return 'Beton';
      case 'select_dialect_description':
        return 'Silakan pilih dialek yang digunakan atasan Anda';
      case 'standard':
        return 'Bahasa Korea Standar';
      case 'gyeonggi':
        return 'Gyeonggi';
      case 'gangwon':
        return 'Gangwon';
      case 'jeolla':
        return 'Jeolla';
      case 'western_gyeongnam':
        return 'Gyeongnam Barat';
      case 'chungcheong':
        return 'Chungcheong';
      case 'jeju':
        return 'Jeju';
      case 'region_standard':
        return 'Bahasa Korea Standar';
      case 'region_gyeonggi':
        return 'Wilayah Gyeonggi';
      case 'region_gangwon':
        return 'Wilayah Gangwon';
      case 'region_jeolla':
        return 'Wilayah Jeolla';
      case 'region_western_gyeongnam':
        return 'Wilayah Gyeongsangnam-do Barat';
      case 'region_gyeongsang':
        return 'Wilayah Gyeongsang';
      case 'region_chungcheong':
        return 'Wilayah Chungcheong';
      case 'region_jeju':
        return 'Wilayah Jeju';
      case 'select_level_description':
        return 'Silakan pilih tingkat belajar bahasa Korea Anda saat ini';
      case 'elementary':
        return 'Dasar';
      case 'intermediate':
        return 'Menengah';
      case 'advanced':
        return 'Lanjutan';
      case 'expert':
        return 'Ahli';
      case 'beginner_description':
        return 'Untuk pemula';
      case 'elementary_description':
        return 'Tingkat dasar';
      case 'intermediate_description':
        return 'Tingkat menengah';
      case 'advanced_description':
        return 'Tingkat lanjutan';
      case 'expert_description':
        return 'Tingkat ahli';
      default:
        return key;
    }
  }
  
  // 한국어 프롬프트
  String _getKoreanPrompt(String key) {
    switch (key) {
      case 'study_title':
        return 'AI와 대화하며 발음 연습하기';
      case 'study_subtitle':
        return '말하는 AI와 대화를 하며 자신의 발음을 테스트합니다';
      case 'start_conversation':
        return '대화 시작하기';
      case 'listen_prompt':
        return 'AI가 말하는 것을 들어보세요';
      case 'repeat_prompt':
        return '이제 따라 말해보세요';
      case 'accuracy_result':
        return '발음 정확도';
      case 'excellent':
        return '훌륭합니다!';
      case 'good':
        return '좋습니다!';
      case 'fair':
        return '보통입니다';
      case 'needs_improvement':
        return '개선이 필요합니다';
      case 'try_again':
        return '다시 시도하기';
      case 'next_word':
        return '다음 단어';
      case 'practice_complete':
        return '연습 완료!';
      default:
        return key;
    }
  }
  
  // 영어 프롬프트
  String _getEnglishPrompt(String key) {
    switch (key) {
      case 'study_title':
        return 'Practice Pronunciation with AI Conversation';
      case 'study_subtitle':
        return 'Test your pronunciation by having conversations with a speaking AI';
      case 'start_conversation':
        return 'Start Conversation';
      case 'listen_prompt':
        return 'Listen to what the AI says';
      case 'repeat_prompt':
        return 'Now repeat after the AI';
      case 'accuracy_result':
        return 'Pronunciation Accuracy';
      case 'excellent':
        return 'Excellent!';
      case 'good':
        return 'Good!';
      case 'fair':
        return 'Fair';
      case 'needs_improvement':
        return 'Needs Improvement';
      case 'try_again':
        return 'Try Again';
      case 'next_word':
        return 'Next Word';
      case 'practice_complete':
        return 'Practice Complete!';
      default:
        return key;
    }
  }
  
  // 베트남어 프롬프트
  String _getVietnamesePrompt(String key) {
    switch (key) {
      case 'study_title':
        return 'Luyện phát âm với AI trò chuyện';
      case 'study_subtitle':
        return 'Kiểm tra phát âm của bạn bằng cách trò chuyện với AI nói';
      case 'start_conversation':
        return 'Bắt đầu trò chuyện';
      case 'listen_prompt':
        return 'Hãy lắng nghe AI nói gì';
      case 'repeat_prompt':
        return 'Bây giờ hãy lặp lại theo AI';
      case 'accuracy_result':
        return 'Độ chính xác phát âm';
      case 'excellent':
        return 'Xuất sắc!';
      case 'good':
        return 'Tốt!';
      case 'fair':
        return 'Trung bình';
      case 'needs_improvement':
        return 'Cần cải thiện';
      case 'try_again':
        return 'Thử lại';
      case 'next_word':
        return 'Từ tiếp theo';
      case 'practice_complete':
        return 'Luyện tập hoàn thành!';
      default:
        return key;
    }
  }
  
  // 태국어 프롬프트
  String _getThaiPrompt(String key) {
    switch (key) {
      case 'study_title':
        return 'ฝึกการออกเสียงกับ AI สนทนา';
      case 'study_subtitle':
        return 'ทดสอบการออกเสียงของคุณโดยการสนทนากับ AI ที่พูดได้';
      case 'start_conversation':
        return 'เริ่มสนทนา';
      case 'listen_prompt':
        return 'ฟังสิ่งที่ AI พูด';
      case 'repeat_prompt':
        return 'ตอนนี้พูดตาม AI';
      case 'accuracy_result':
        return 'ความแม่นยำในการออกเสียง';
      case 'excellent':
        return 'ยอดเยี่ยม!';
      case 'good':
        return 'ดี!';
      case 'fair':
        return 'พอใช้';
      case 'needs_improvement':
        return 'ต้องปรับปรุง';
      case 'try_again':
        return 'ลองใหม่';
      case 'next_word':
        return 'คำถัดไป';
      case 'practice_complete':
        return 'ฝึกเสร็จแล้ว!';
      default:
        return key;
    }
  }
  
  // 인도네시아어 프롬프트
  String _getIndonesianPrompt(String key) {
    switch (key) {
      case 'study_title':
        return 'Latih Pengucapan dengan Percakapan AI';
      case 'study_subtitle':
        return 'Uji pengucapan Anda dengan berbicara dengan AI yang berbicara';
      case 'start_conversation':
        return 'Mulai Percakapan';
      case 'listen_prompt':
        return 'Dengarkan apa yang dikatakan AI';
      case 'repeat_prompt':
        return 'Sekarang ulangi setelah AI';
      case 'accuracy_result':
        return 'Akurasi Pengucapan';
      case 'excellent':
        return 'Luar biasa!';
      case 'good':
        return 'Bagus!';
      case 'fair':
        return 'Cukup';
      case 'needs_improvement':
        return 'Perlu Perbaikan';
      case 'try_again':
        return 'Coba Lagi';
      case 'next_word':
        return 'Kata Berikutnya';
      case 'practice_complete':
        return 'Latihan Selesai!';
      default:
        return key;
    }
  }
  
  // 한국어 학습용 용어
  List<Map<String, String>> _getKoreanWords() {
    return [
      {'korean': '안녕하세요', 'translation': 'Hello', 'category': '인사'},
      {'korean': '감사합니다', 'translation': 'Thank you', 'category': '인사'},
      {'korean': '죄송합니다', 'translation': 'Sorry', 'category': '인사'},
      {'korean': '일해라', 'translation': 'Work!', 'category': '직장'},
      {'korean': '빨리해라', 'translation': 'Hurry up!', 'category': '직장'},
      {'korean': '잘했어', 'translation': 'Good job!', 'category': '직장'},
      {'korean': '뭐하노', 'translation': 'What are you doing?', 'category': '사투리'},
      {'korean': '고맙수다', 'translation': 'Thank you', 'category': '사투리'},
      {'korean': '어디가노', 'translation': 'Where are you going?', 'category': '사투리'},
    ];
  }
  
  // 영어 학습용 용어
  List<Map<String, String>> _getEnglishWords() {
    return [
      {'korean': '안녕하세요', 'translation': 'Hello', 'category': 'Greeting'},
      {'korean': '감사합니다', 'translation': 'Thank you', 'category': 'Greeting'},
      {'korean': '죄송합니다', 'translation': 'Sorry', 'category': 'Greeting'},
      {'korean': '일해라', 'translation': 'Work!', 'category': 'Workplace'},
      {'korean': '빨리해라', 'translation': 'Hurry up!', 'category': 'Workplace'},
      {'korean': '잘했어', 'translation': 'Good job!', 'category': 'Workplace'},
      {'korean': '뭐하노', 'translation': 'What are you doing?', 'category': 'Dialect'},
      {'korean': '고맙수다', 'translation': 'Thank you', 'category': 'Dialect'},
      {'korean': '어디가노', 'translation': 'Where are you going?', 'category': 'Dialect'},
    ];
  }
  
  // 베트남어 학습용 용어
  List<Map<String, String>> _getVietnameseWords() {
    return [
      {'korean': '안녕하세요', 'translation': 'Xin chào', 'category': 'Chào hỏi'},
      {'korean': '감사합니다', 'translation': 'Cảm ơn', 'category': 'Chào hỏi'},
      {'korean': '죄송합니다', 'translation': 'Xin lỗi', 'category': 'Chào hỏi'},
      {'korean': '일해라', 'translation': 'Làm việc!', 'category': 'Nơi làm việc'},
      {'korean': '빨리해라', 'translation': 'Nhanh lên!', 'category': 'Nơi làm việc'},
      {'korean': '잘했어', 'translation': 'Làm tốt!', 'category': 'Nơi làm việc'},
      {'korean': '뭐하노', 'translation': 'Bạn đang làm gì?', 'category': 'Phương ngữ'},
      {'korean': '고맙수다', 'translation': 'Cảm ơn', 'category': 'Phương ngữ'},
      {'korean': '어디가노', 'translation': 'Bạn đi đâu?', 'category': 'Phương ngữ'},
    ];
  }
  
  // 태국어 학습용 용어
  List<Map<String, String>> _getThaiWords() {
    return [
      {'korean': '안녕하세요', 'translation': 'สวัสดี', 'category': 'การทักทาย'},
      {'korean': '감사합니다', 'translation': 'ขอบคุณ', 'category': 'การทักทาย'},
      {'korean': '죄송합니다', 'translation': 'ขออภัย', 'category': 'การทักทาย'},
      {'korean': '일해라', 'translation': 'ทำงาน!', 'category': 'ที่ทำงาน'},
      {'korean': '빨리해라', 'translation': 'เร็วขึ้น!', 'category': 'ที่ทำงาน'},
      {'korean': '잘했어', 'translation': 'ทำได้ดี!', 'category': 'ที่ทำงาน'},
      {'korean': '뭐하노', 'translation': 'คุณกำลังทำอะไร?', 'category': 'สำเนียง'},
      {'korean': '고맙수다', 'translation': 'ขอบคุณ', 'category': 'สำเนียง'},
      {'korean': '어디가노', 'translation': 'คุณไปไหน?', 'category': 'สำเนียง'},
    ];
  }
  
  // 인도네시아어 학습용 용어
  List<Map<String, String>> _getIndonesianWords() {
    return [
      {'korean': '안녕하세요', 'translation': 'Halo', 'category': 'Sapaan'},
      {'korean': '감사합니다', 'translation': 'Terima kasih', 'category': 'Sapaan'},
      {'korean': '죄송합니다', 'translation': 'Maaf', 'category': 'Sapaan'},
      {'korean': '일해라', 'translation': 'Bekerja!', 'category': 'Tempat Kerja'},
      {'korean': '빨리해라', 'translation': 'Cepat!', 'category': 'Tempat Kerja'},
      {'korean': '잘했어', 'translation': 'Bagus!', 'category': 'Tempat Kerja'},
      {'korean': '뭐하노', 'translation': 'Apa yang kamu lakukan?', 'category': 'Dialek'},
      {'korean': '고맙수다', 'translation': 'Terima kasih', 'category': 'Dialek'},
      {'korean': '어디가노', 'translation': 'Kamu mau ke mana?', 'category': 'Dialek'},
    ];
  }
}
