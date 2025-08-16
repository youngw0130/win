import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../providers/app_provider.dart';
import 'study_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(appProvider.getText('main_screen')),
            backgroundColor: Colors.blue[600],
            foregroundColor: Colors.white,
            actions: [
              IconButton(
                icon: const Icon(Icons.settings),
                onPressed: () {
                  // 설정 화면으로 이동 (향후 구현)
                },
              ),
            ],
          ),
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.blue[50]!,
                  Colors.white,
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 환영 메시지
                  Text(
                    appProvider.getText('welcome_message'),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[800],
                    ),
                  ),
                  
                  const SizedBox(height: 8),
                  
                  Text(
                    '${appProvider.getText('study')}${appProvider.getText('study_start_message')}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // 사용자 설정 정보 카드
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white,
                            Colors.blue[50]!,
                          ],
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            appProvider.getText('current_settings'),
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue[800],
                            ),
                          ),
                          
                          const SizedBox(height: 16),
                          
                          _buildInfoRow(appProvider.getText('language'), _getLanguageName(appProvider.selectedLanguage)),
                          _buildInfoRow(appProvider.getText('industry'), _getIndustryName(appProvider.selectedIndustry)),
                          _buildInfoRow(appProvider.getText('job'), _getJobName(appProvider.selectedJob)),
                          _buildInfoRow(appProvider.getText('dialect'), _getDialectName(appProvider.selectedDialect)),
                          _buildInfoRow(appProvider.getText('level'), _getLevelName(appProvider.selectedLevel)),
                          _buildInfoRow(appProvider.getText('daily_categories'), _getDailyCategoryNames(appProvider.selectedDailyCategories)),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // 학습하기 카드
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => StudyScreen(),
                        ),
                      );
                    },
                    child: Card(
                      elevation: 6,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.green[400]!,
                              Colors.green[600]!,
                            ],
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(
                                    Icons.school,
                                    color: Colors.white,
                                    size: 32,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        appProvider.getText('study'),
                                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        appProvider.getText('ai_conversation_description'),
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.9),
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // 단어장 카드
                  GestureDetector(
                    onTap: () {
                      _showComingSoonDialog(context, appProvider.getText('vocabulary'));
                    },
                    child: Card(
                      elevation: 6,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.orange[400]!,
                              Colors.orange[600]!,
                            ],
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(
                                    Icons.book,
                                    color: Colors.white,
                                    size: 32,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        appProvider.getText('vocabulary'),
                                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        appProvider.getText('vocabulary_description'),
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.9),
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
  
  Color _getLanguageFlagColor(String languageCode) {
    switch (languageCode) {
      case 'ko':
        return Colors.red;
      case 'en':
        return Colors.blue;
      case 'vi':
        return Colors.red;
      case 'th':
        return Colors.blue;
      case 'id':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
  
  String _getLanguageName(String languageCode) {
    switch (languageCode) {
      case 'ko':
        return '한국어';
      case 'en':
        return 'English';
      case 'vi':
        return 'Tiếng Việt';
      case 'th':
        return 'ไทย';
      case 'id':
        return 'Bahasa Indonesia';
      default:
        return '한국어';
    }
  }
  
  String _getIndustryName(String industryCode) {
    switch (industryCode) {
      case 'agriculture':
        return '농축산업';
      case 'fishing':
        return '어업';
      case 'manufacturing':
        return '제조업';
      case 'construction':
        return '건설업';
      default:
        return '건설업';
    }
  }
  
  String _getJobName(String jobCode) {
    switch (jobCode) {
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
      case 'painting':
        return '도장';
      case 'bricklaying':
        return '조적';
      case 'tiling':
        return '타일';
      case 'concrete':
        return '콘크리트';
      default:
        return '도장';
    }
  }
  
  String _getDialectName(String dialectCode) {
    switch (dialectCode) {
      case 'standard':
        return '표준어';
      case 'gyeonggi':
        return '경기도';
      case 'gangwon':
        return '강원도';
      case 'jeolla':
        return '전라도';
      case 'gyeongnam_west':
        return '서부경남';
      case 'gyeongsang':
        return '경상도';
      case 'chungcheong':
        return '충청도';
      case 'jeju':
        return '제주도';
      default:
        return '경상도';
    }
  }
  
  String _getLevelName(String levelCode) {
    switch (levelCode) {
      case 'beginner':
        return '초심자';
      case 'elementary':
        return '초급';
      case 'intermediate':
        return '중급';
      case 'advanced':
        return '고급';
      case 'expert':
        return '전문가';
      default:
        return '초심자';
    }
  }
  
  String _getDailyCategoryNames(List<String> categories) {
    final names = categories.map((code) {
      switch (code) {
        case 'medical':
          return '의료건강';
        case 'public':
          return '행정공공서비스';
        case 'culture':
          return '문화여가';
        case 'finance':
          return '금융소비';
        case 'transport':
          return '교통이동';
        default:
          return code;
      }
    }).toList();
    
    return names.join(', ');
  }
  
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: Colors.blue[800],
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
  
  void _showComingSoonDialog(BuildContext context, String feature) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('준비 중'),
        content: Text('$feature 기능은 준비 중입니다. 곧 만나보실 수 있습니다!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('확인'),
          ),
        ],
      ),
    );
  }
}
