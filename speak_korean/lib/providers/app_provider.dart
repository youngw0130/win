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
        return '안녕하세요, 만나서 반갑습니다.';
      case 'script_2':
        return '저는 베트남 사람입니다. 한국에 일하러 왔습니다.';
      case 'script_3':
        return '불나 불나, 피났어 피났어';
      case 'script_4':
        return '사장님 아파요. 배가 아파서 병원에 갑니다.';
      case 'script_5':
        return '팁 바꿔야 하나요? 신나 해요?';
      case 'script_6':
        return '행님 어디가네?';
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
        return '\'안녕하세요\'. 첫 수업을 시작해 볼까요? \'안녕하세요\'는 처음 만났을 때 하는 인사말입니다. 더 정중하게 이렇게 말할 수 있습니다. \'안녕하세요, 만나서 반갑습니다\' 따라 해볼까요?';
      case 'script_2':
        return '잘했어요. 인사를 할 때 출신이 어디인지, 왜 한국에 왔는지를 함께 말해도 좋습니다. 이렇게요. \'저는 베트남 사람입니다. 한국에 일하러 왔습니다\' 따라 해볼까요?';
      case 'script_3':
        return '좋았어요. 이번에는 긴급한 상황에서 쓰이는 표현을 알아볼까요? 불이 나거나 피가 났을 때는 이렇게 말하면 됩니다. \'불나 불나, 피났어 피났어\' 따라 해볼까요?';
      case 'script_4':
        return '잘했어요. 처음이라 여러 표현에 익숙지 않을 때는 같은 말을 반복함으로써 긴급함을 표현할 수 있습니다. 이번에는 아픈 상황에서 쓸 수 있는 말을 배워볼까요? 병원에 가고 싶을 때는 이렇게 말하면 됩니다. \'사장님 아파요. 배가 아파서 병원에 갑니다.\' 따라 해볼까요?';
      case 'script_5':
        return '완벽해요. 일을 하다가 \'팁 바꿔야 하나요?\'는 실리콘 건의 팁을 바꿔야 하는지 물어볼 때 씁니다. 또 페인트의 신나를 섞어야 할지 물을 때는 \'신나 해요?\'라고 물어볼 수 있습니다. 따라 해볼까요? \'팁 바꿔야 하나요?\', \'신나 해요?\'';
      case 'script_6':
        return '잘했어요. 마지막으로 사투리 표현도 배워볼게요. 경상도에서 형이 어디 가는지를 물어볼 때 이런 표현을 쓸 수 있어요. \'행님 어디가네?\' 따라 해볼까요?';
      default:
        return key;
    }
  }
  
  // 영어 스크립트 프롬프트
  String _getEnglishScriptPrompt(String key) {
    switch (key) {
      case 'script_1':
        return "Let's start the first lesson. '안녕하세요' is a greeting used when you meet someone for the first time. You can say it more politely like this: '안녕하세요, 만나서 반갑습니다'. Shall we repeat?";
      case 'script_2':
        return "Great job. When greeting, it's good to also say where you're from and why you came to Korea. Like this: '저는 베트남 사람입니다. 한국에 일하러 왔습니다'. Let's try repeating.";
      case 'script_3':
        return "Good. Now let's learn expressions used in emergencies. When there is a fire or bleeding, you can say: '불나 불나, 피났어 피났어'. Please repeat.";
      case 'script_4':
        return "Well done. If you're not used to many expressions yet, repeating the same words can convey urgency. Now let's learn what to say when you're sick. When you want to go to the hospital, say: '사장님 아파요. 배가 아파서 병원에 갑니다.' Please repeat.";
      case 'script_5':
        return "Perfect. At work, '팁 바꿔야 하나요?' is used to ask if you should change the tip of a silicone gun. When asking whether to mix thinner for paint, you can say '신나 해요?'. Let's repeat: '팁 바꿔야 하나요?', '신나 해요?'";
      case 'script_6':
        return "Great. Finally, let's learn a dialect expression. In Gyeongsang-do, you can ask where an older brother is going with: '행님 어디가네?' Please repeat.";
      default:
        return key;
    }
  }
  
  // 베트남어 스크립트 프롬프트
  String _getVietnameseScriptPrompt(String key) {
    switch (key) {
      case 'script_1':
        return "Chúng ta bắt đầu bài học đầu tiên nhé? '안녕하세요' là lời chào khi gặp lần đầu. Bạn có thể nói lịch sự hơn như thế này: '안녕하세요, 만나서 반갑습니다'. Hãy lặp lại nhé.";
      case 'script_2':
        return "Tốt lắm. Khi chào hỏi, bạn cũng có thể nói bạn đến từ đâu và vì sao bạn đến Hàn Quốc. Ví dụ: '저는 베트남 사람입니다. 한국에 일하러 왔습니다'. Cùng lặp lại nhé.";
      case 'script_3':
        return "Tốt. Bây giờ học các câu dùng trong tình huống khẩn cấp. Khi có cháy hoặc chảy máu, bạn có thể nói: '불나 불나, 피났어 피났어'. Hãy lặp lại.";
      case 'script_4':
        return "Giỏi lắm. Khi chưa quen nhiều cách diễn đạt, lặp lại cùng một câu cũng giúp thể hiện sự khẩn cấp. Bây giờ học câu dùng khi bị đau. Khi muốn đi bệnh viện, hãy nói: '사장님 아파요. 배가 아파서 병원에 갑니다.' Hãy lặp lại.";
      case 'script_5':
        return "Hoàn hảo. Khi làm việc, '팁 바꿔야 하나요?' dùng khi hỏi có cần thay đầu súng silicon không. Khi muốn hỏi có pha dung môi cho sơn không, bạn có thể nói '신나 해요?'. Cùng lặp lại: '팁 바꿔야 하나요?', '신나 해요?'";
      case 'script_6':
        return "Tốt lắm. Cuối cùng, học một cách nói phương ngữ. Ở tỉnh Gyeongsang, bạn có thể hỏi đi đâu như sau: '행님 어디가네?'. Hãy lặp lại.";
      default:
        return key;
    }
  }
  
  // 태국어 스크립트 프롬프트
  String _getThaiScriptPrompt(String key) {
    switch (key) {
      case 'script_1':
        return "มาเริ่มบทเรียนแรกกันเถอะ '안녕하세요' เป็นคำทักทายเมื่อพบกันครั้งแรก คุณสามารถพูดให้สุภาพขึ้นได้แบบนี้: '안녕하세요, 만나서 반갑습니다' มาพูดตามกันไหม";
      case 'script_2':
        return "เก่งมาก เวลาเราทักทาย อาจบอกด้วยว่ามาจากไหนและทำไมถึงมาประเทศเกาหลี ตัวอย่างเช่น: '저는 베트남 사람입니다. 한국에 일하러 왔습니다' มาลองพูดตามกัน";
      case 'script_3':
        return "ดีมาก คราวนี้มารู้จักสำนวนที่ใช้ในสถานการณ์ฉุกเฉิน หากเกิดไฟไหม้หรือมีเลือดออก สามารถพูดว่า: '불나 불나, 피났어 피났어' กรุณาพูดตาม";
      case 'script_4':
        return "เยี่ยม หากยังไม่คุ้นเคยกับหลายสำนวน การพูดซ้ำสามารถสื่อถึงความเร่งด่วนได้ ตอนนี้มารู้จักสำนวนเมื่อป่วย หากอยากไปโรงพยาบาล ให้พูดว่า: '사장님 아파요. 배가 아파서 병원에 갑니다.' พูดตามกันนะ";
      case 'script_5':
        return "สมบูรณ์แบบ ขณะทำงาน '팁 바꿔야 하나요?' ใช้ถามว่าต้องเปลี่ยนหัวปืนซิลิโคนไหม และเวลาจะถามว่าต้องผสมน้ำยาทินเนอร์สำหรับสีไหม สามารถพูดว่า '신나 해요?' มาพูดตาม: '팁 바꿔야 하나요?', '신나 해요?'";
      case 'script_6':
        return "เก่งมาก สุดท้ายมาศึกษาสำนวนท้องถิ่นกัน ที่คยองซังโด สามารถถามว่าไปไหนได้ว่า: '행님 어디가네?' กรุณาพูดตาม";
      default:
        return key;
    }
  }
  
  // 인도네시아어 스크립트 프롬프트
  String _getIndonesianScriptPrompt(String key) {
    switch (key) {
      case 'script_1':
        return "Mari mulai pelajaran pertama. '안녕하세요' adalah salam saat pertama kali bertemu. Anda bisa mengatakannya lebih sopan seperti ini: '안녕하세요, 만나서 반갑습니다'. Ayo ulangi.";
      case 'script_2':
        return "Bagus. Saat menyapa, Anda juga bisa mengatakan dari mana asal Anda dan mengapa datang ke Korea. Contohnya: '저는 베트남 사람입니다. 한국에 일하러 왔습니다'. Mari ulangi.";
      case 'script_3':
        return "Baik. Sekarang pelajari ungkapan untuk situasi darurat. Saat ada kebakaran atau pendarahan, Anda bisa berkata: '불나 불나, 피났어 피났어'. Silakan ulangi.";
      case 'script_4':
        return "Bagus sekali. Jika belum terbiasa dengan banyak ungkapan, mengulangi kalimat yang sama dapat menunjukkan keadaan darurat. Sekarang pelajari ungkapan saat sakit. Ketika ingin pergi ke rumah sakit, katakan: '사장님 아파요. 배가 아파서 병원에 갑니다.' Mari ulangi.";
      case 'script_5':
        return "Sempurna. Saat bekerja, '팁 바꿔야 하나요?' digunakan untuk menanyakan apakah harus mengganti ujung pistol silikon. Saat ingin menanyakan apakah perlu mencampur thinner untuk cat, Anda bisa mengatakan '신나 해요?'. Mari ulangi: '팁 바꿔야 하나요?', '신나 해요?'";
      case 'script_6':
        return "Bagus. Terakhir, mari pelajari ungkapan dialek. Di Gyeongsang-do, Anda bisa bertanya seperti ini: '행님 어디가네?' Silakan ulangi.";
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
      case 'hide':
        return '숨기기';
      case 'save':
        return '저장';
      case 'retry':
        return '다시';
      case 'recording':
        return '녹음 중...';
      case 'hold_to_record':
        return '마이크를 길게 눌러 녹음';
      case 'listen':
        return '듣기';
      case 'translate':
        return '번역';
      case 'progress':
        return '진행 상황';
      case 'practice_complete_title':
        return '연습 완료!';
      case 'practice_complete_message_1':
        return '오늘의 모든 연습을 완료했습니다!';
      case 'practice_complete_message_2':
        return '정말 잘했어요! 🎉';
      case 'complete':
        return '완료';
      case 'pronunciation_improvement_needed':
        return '발음 개선 필요';
      case 'pronunciation_issue':
        return '발음에 약간의 문제가 있어요.';
      case 'try_again_message':
        return '다시 한 번 시도해보세요!';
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
      case 'hide':
        return 'Hide';
      case 'save':
        return 'Save';
      case 'retry':
        return 'Retry';
      case 'recording':
        return 'Recording...';
      case 'hold_to_record':
        return 'Hold the mic to record';
      case 'listen':
        return 'Listen';
      case 'translate':
        return 'Translate';
      case 'progress':
        return 'Progress';
      case 'practice_complete_title':
        return 'Practice Complete!';
      case 'practice_complete_message_1':
        return 'You have completed all practice for today!';
      case 'practice_complete_message_2':
        return 'Great job! 🎉';
      case 'complete':
        return 'Done';
      case 'pronunciation_improvement_needed':
        return 'Pronunciation Improvement Needed';
      case 'pronunciation_issue':
        return 'There are slight issues with your pronunciation.';
      case 'try_again_message':
        return 'Please try again!';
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
      case 'hide':
        return 'Ẩn';
      case 'save':
        return 'Lưu';
      case 'retry':
        return 'Thử lại';
      case 'recording':
        return 'Đang ghi...';
      case 'hold_to_record':
        return 'Nhấn giữ micro để ghi âm';
      case 'listen':
        return 'Nghe';
      case 'translate':
        return 'Dịch';
      case 'progress':
        return 'Tiến độ';
      case 'practice_complete_title':
        return 'Hoàn thành luyện tập!';
      case 'practice_complete_message_1':
        return 'Bạn đã hoàn thành tất cả luyện tập hôm nay!';
      case 'practice_complete_message_2':
        return 'Làm rất tốt! 🎉';
      case 'complete':
        return 'Hoàn tất';
      case 'pronunciation_improvement_needed':
        return 'Cần cải thiện phát âm';
      case 'pronunciation_issue':
        return 'Phát âm của bạn còn một chút vấn đề.';
      case 'try_again_message':
        return 'Hãy thử lại nhé!';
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
      case 'hide':
        return 'ซ่อน';
      case 'save':
        return 'บันทึก';
      case 'retry':
        return 'ลองอีกครั้ง';
      case 'recording':
        return 'กำลังบันทึก...';
      case 'hold_to_record':
        return 'กดปุ่มไมค์ค้างเพื่อบันทึก';
      case 'listen':
        return 'ฟัง';
      case 'translate':
        return 'แปล';
      case 'progress':
        return 'ความคืบหน้า';
      case 'practice_complete_title':
        return 'ฝึกเสร็จสิ้น!';
      case 'practice_complete_message_1':
        return 'คุณได้ทำแบบฝึกหัดวันนี้ครบแล้ว!';
      case 'practice_complete_message_2':
        return 'เยี่ยมมาก! 🎉';
      case 'complete':
        return 'เสร็จสิ้น';
      case 'pronunciation_improvement_needed':
        return 'ควรปรับปรุงการออกเสียง';
      case 'pronunciation_issue':
        return 'การออกเสียงของคุณมีปัญหาเล็กน้อย.';
      case 'try_again_message':
        return 'โปรดลองอีกครั้ง!';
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
      case 'hide':
        return 'Sembunyikan';
      case 'save':
        return 'Simpan';
      case 'retry':
        return 'Coba lagi';
      case 'recording':
        return 'Merekam...';
      case 'hold_to_record':
        return 'Tahan mikrofon untuk merekam';
      case 'listen':
        return 'Dengar';
      case 'translate':
        return 'Terjemahkan';
      case 'progress':
        return 'Progres';
      case 'practice_complete_title':
        return 'Latihan Selesai!';
      case 'practice_complete_message_1':
        return 'Anda telah menyelesaikan semua latihan hari ini!';
      case 'practice_complete_message_2':
        return 'Kerja bagus! 🎉';
      case 'complete':
        return 'Selesai';
      case 'pronunciation_improvement_needed':
        return 'Perlu Peningkatan Pengucapan';
      case 'pronunciation_issue':
        return 'Ada sedikit masalah pada pengucapan Anda.';
      case 'try_again_message':
        return 'Silakan coba lagi!';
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
