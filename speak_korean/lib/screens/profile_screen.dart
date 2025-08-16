import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('프로필'),
      ),
      body: Consumer<AppProvider>(
        builder: (context, appProvider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // 사용자 정보 카드
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.blue[100],
                          child: Icon(
                            Icons.person,
                            size: 50,
                            color: Colors.blue[600],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '외국인 노동자',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '한국어 학습 중',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 24),
                        
                        // 레벨과 포인트 정보
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.blue[50],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      '${appProvider.userLevel}',
                                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue[600],
                                      ),
                                    ),
                                    Text(
                                      '레벨',
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        color: Colors.blue[700],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.green[50],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      '${appProvider.totalPoints}',
                                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green[600],
                                      ),
                                    ),
                                    Text(
                                      '포인트',
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        color: Colors.green[700],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // 설정 메뉴
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.language, color: Colors.blue[600]),
                        title: const Text('언어 설정'),
                        subtitle: Text(_getLanguageName(appProvider.userLanguage)),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () => _showLanguageDialog(context, appProvider),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: Icon(
                          appProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                          color: Colors.orange[600],
                        ),
                        title: const Text('다크 모드'),
                        subtitle: Text(appProvider.isDarkMode ? '켜짐' : '꺼짐'),
                        trailing: Switch(
                          value: appProvider.isDarkMode,
                          onChanged: (value) {
                            appProvider.toggleDarkMode();
                          },
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: Icon(Icons.notifications, color: Colors.green[600]),
                        title: const Text('알림 설정'),
                        subtitle: const Text('학습 알림'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          // 알림 설정 화면으로 이동
                        },
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: Icon(Icons.help_outline, color: Colors.purple[600]),
                        title: const Text('도움말'),
                        subtitle: const Text('앱 사용법'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          _showHelpDialog(context);
                        },
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: Icon(Icons.info_outline, color: Colors.grey[600]),
                        title: const Text('앱 정보'),
                        subtitle: const Text('버전 1.0.0'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          _showAppInfoDialog(context);
                        },
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // 통계 정보
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '학습 통계',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildStatItem(
                          icon: Icons.school,
                          title: '완료한 레슨',
                          value: '${(appProvider.totalPoints / 10).floor()}',
                          color: Colors.blue,
                        ),
                        const SizedBox(height: 12),
                        _buildStatItem(
                          icon: Icons.timer,
                          title: '학습 시간',
                          value: '${(appProvider.totalPoints / 5).floor()}분',
                          color: Colors.green,
                        ),
                        const SizedBox(height: 12),
                        _buildStatItem(
                          icon: Icons.trending_up,
                          title: '연속 학습',
                          value: '${(appProvider.totalPoints / 20).floor()}일',
                          color: Colors.orange,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildStatItem({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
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
  
  void _showLanguageDialog(BuildContext context, AppProvider appProvider) {
    final languages = [
      {'code': 'ko', 'name': '한국어', 'native': '한국어'},
      {'code': 'en', 'name': 'English', 'native': 'English'},
      {'code': 'vi', 'name': 'Tiếng Việt', 'native': 'Tiếng Việt'},
      {'code': 'th', 'name': 'ไทย', 'native': 'ไทย'},
      {'code': 'id', 'name': 'Bahasa Indonesia', 'native': 'Bahasa Indonesia'},
    ];
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('언어 선택'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: languages.map((lang) => ListTile(
            title: Text(lang['native']!),
            subtitle: Text(lang['name']!),
            trailing: appProvider.userLanguage == lang['code']
                ? Icon(Icons.check, color: Colors.green[600])
                : null,
            onTap: () {
              appProvider.setUserLanguage(lang['code']!);
              Navigator.of(context).pop();
            },
          )).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('취소'),
          ),
        ],
      ),
    );
  }
  
  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('도움말'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '스픽 앱 사용법',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 16),
              Text('1. 홈: 학습할 레슨을 선택하세요'),
              Text('2. 연습: 배운 내용을 연습해보세요'),
              Text('3. 프로필: 설정과 통계를 확인하세요'),
              SizedBox(height: 16),
              Text(
                '학습 팁',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 8),
              Text('• 매일 조금씩 꾸준히 학습하세요'),
              Text('• 발음을 따라 읽어보세요'),
              Text('• 연습 문제를 풀어보세요'),
              Text('• 실제 상황에서 사용해보세요'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('확인'),
          ),
        ],
      ),
    );
  }
  
  void _showAppInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('앱 정보'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('스픽 - 한국어 학습'),
            SizedBox(height: 8),
            Text('버전: 1.0.0'),
            SizedBox(height: 8),
            Text('외국인 노동자를 위한 한국어 학습 앱입니다.'),
            SizedBox(height: 8),
            Text('특히 직장에서 사용하는 용어와 지역 사투리를 중점적으로 다룹니다.'),
          ],
        ),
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
