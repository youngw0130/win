import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../providers/app_provider.dart';
import '../widgets/lesson_card.dart';
import '../widgets/category_card.dart';
import '../models/lesson.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  
  final List<Lesson> _sampleLessons = [
    Lesson(
      id: '1',
      title: '공장에서 자주 쓰는 표현',
      description: '공장 현장에서 상사가 자주 사용하는 지시어와 표현들을 배워봅시다.',
      category: 'workplace',
      level: 1,
      contents: [
        LessonContent(
          id: '1-1',
          type: 'vocabulary',
          koreanText: '일해라',
          translation: 'Work!',
          audioUrl: 'assets/audio/work.mp3',
        ),
        LessonContent(
          id: '1-2',
          type: 'vocabulary',
          koreanText: '빨리해라',
          translation: 'Hurry up!',
          audioUrl: 'assets/audio/hurry.mp3',
        ),
      ],
    ),
    Lesson(
      id: '2',
      title: '부산 사투리 기초',
      description: '부산 지역에서 자주 사용되는 사투리 표현들을 배워봅시다.',
      category: 'dialect',
      level: 1,
      contents: [
        LessonContent(
          id: '2-1',
          type: 'vocabulary',
          koreanText: '뭐하노',
          translation: 'What are you doing?',
          audioUrl: 'assets/audio/what.mp3',
        ),
        LessonContent(
          id: '2-2',
          type: 'vocabulary',
          koreanText: '고맙수다',
          translation: 'Thank you',
          audioUrl: 'assets/audio/thanks.mp3',
        ),
      ],
    ),
  ];
  
  final List<Map<String, dynamic>> _categories = [
    {
      'title': '직장용어',
      'icon': Icons.work,
      'color': Colors.blue,
      'count': 15,
    },
    {
      'title': '사투리',
      'icon': Icons.language,
      'color': Colors.green,
      'count': 20,
    },
    {
      'title': '일상회화',
      'icon': Icons.chat,
      'color': Colors.orange,
      'count': 25,
    },
    {
      'title': '안전용어',
      'icon': Icons.security,
      'color': Colors.red,
      'count': 10,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 120,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: const Text(
                  '스픽',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Colors.blue, Colors.purple],
                    ),
                  ),
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.settings, color: Colors.white),
                  onPressed: () => context.go('/profile'),
                ),
              ],
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 사용자 정보 카드
                    Consumer<AppProvider>(
                      builder: (context, appProvider, child) {
                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 30,
                                  backgroundColor: Colors.blue[100],
                                  child: Icon(
                                    Icons.person,
                                    size: 30,
                                    color: Colors.blue[600],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '레벨 ${appProvider.userLevel}',
                                        style: Theme.of(context).textTheme.titleMedium,
                                      ),
                                      Text(
                                        '${appProvider.totalPoints} 포인트',
                                        style: Theme.of(context).textTheme.bodyMedium,
                                      ),
                                      LinearProgressIndicator(
                                        value: (appProvider.totalPoints % 100) / 100,
                                        backgroundColor: Colors.grey[300],
                                        valueColor: AlwaysStoppedAnimation<Color>(
                                          Colors.blue[600]!,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // 카테고리 섹션
                    Text(
                      '학습 카테고리',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1.2,
                      ),
                      itemCount: _categories.length,
                      itemBuilder: (context, index) {
                        return CategoryCard(
                          title: _categories[index]['title'],
                          icon: _categories[index]['icon'],
                          color: _categories[index]['color'],
                          count: _categories[index]['count'],
                          onTap: () {
                            // 카테고리별 레슨 화면으로 이동
                          },
                        );
                      },
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // 추천 레슨 섹션
                    Text(
                      '추천 레슨',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _sampleLessons.length,
                      itemBuilder: (context, index) {
                        return LessonCard(
                          lesson: _sampleLessons[index],
                          onTap: () {
                            context.go('/lesson/${_sampleLessons[index].id}');
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          
          switch (index) {
            case 1:
              context.go('/practice');
              break;
            case 2:
              context.go('/profile');
              break;
          }
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: '홈',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: '연습',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: '프로필',
          ),
        ],
      ),
    );
  }
}
