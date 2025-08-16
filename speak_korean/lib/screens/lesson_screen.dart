import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../providers/app_provider.dart';
import '../models/lesson.dart';
import '../widgets/lesson_content_widget.dart';

class LessonScreen extends StatefulWidget {
  final String lessonId;
  
  const LessonScreen({
    super.key,
    required this.lessonId,
  });

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  int _currentContentIndex = 0;
  bool _isCompleted = false;
  
  // 샘플 레슨 데이터 (실제로는 API나 데이터베이스에서 가져올 것)
  late Lesson _lesson;
  
  @override
  void initState() {
    super.initState();
    _loadLesson();
  }
  
  void _loadLesson() {
    // 실제로는 API 호출이나 데이터베이스에서 가져올 것
    _lesson = Lesson(
      id: widget.lessonId,
      title: widget.lessonId == '1' ? '공장에서 자주 쓰는 표현' : '부산 사투리 기초',
      description: widget.lessonId == '1' 
          ? '공장 현장에서 상사가 자주 사용하는 지시어와 표현들을 배워봅시다.'
          : '부산 지역에서 자주 사용되는 사투리 표현들을 배워봅시다.',
      category: widget.lessonId == '1' ? 'workplace' : 'dialect',
      level: 1,
      contents: [
        LessonContent(
          id: '${widget.lessonId}-1',
          type: 'vocabulary',
          koreanText: widget.lessonId == '1' ? '일해라' : '뭐하노',
          translation: widget.lessonId == '1' ? 'Work!' : 'What are you doing?',
          audioUrl: 'assets/audio/work.mp3',
        ),
        LessonContent(
          id: '${widget.lessonId}-2',
          type: 'vocabulary',
          koreanText: widget.lessonId == '1' ? '빨리해라' : '고맙수다',
          translation: widget.lessonId == '1' ? 'Hurry up!' : 'Thank you',
          audioUrl: 'assets/audio/hurry.mp3',
        ),
        LessonContent(
          id: '${widget.lessonId}-3',
          type: 'practice',
          koreanText: '연습 문제',
          translation: 'Practice Question',
          options: ['일해라', '빨리해라', '잘했어'],
          correctAnswer: '일해라',
          explanation: '상사가 일을 시킬 때 사용하는 표현입니다.',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_lesson.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              _showHelpDialog();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // 진행률 표시
          LinearProgressIndicator(
            value: (_currentContentIndex + 1) / _lesson.contents.length,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(
              Colors.blue[600]!,
            ),
          ),
          
          // 현재 콘텐츠 표시
          Expanded(
            child: PageView.builder(
              itemCount: _lesson.contents.length,
              onPageChanged: (index) {
                setState(() {
                  _currentContentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return LessonContentWidget(
                  content: _lesson.contents[index],
                  onNext: () {
                    if (index < _lesson.contents.length - 1) {
                      setState(() {
                        _currentContentIndex = index + 1;
                      });
                    } else {
                      _completeLesson();
                    }
                  },
                );
              },
            ),
          ),
          
          // 네비게이션 버튼
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                if (_currentContentIndex > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _currentContentIndex--;
                        });
                      },
                      child: const Text('이전'),
                    ),
                  ),
                if (_currentContentIndex > 0) const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (_currentContentIndex < _lesson.contents.length - 1) {
                        setState(() {
                          _currentContentIndex++;
                        });
                      } else {
                        _completeLesson();
                      }
                    },
                    child: Text(
                      _currentContentIndex < _lesson.contents.length - 1 
                          ? '다음' 
                          : '완료',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  void _completeLesson() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('레슨 완료!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.celebration,
              size: 64,
              color: Colors.green,
            ),
            const SizedBox(height: 16),
            Text('${_lesson.title} 레슨을 완료했습니다!'),
            const SizedBox(height: 8),
            Text('+${_lesson.points} 포인트를 획득했습니다!'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.go('/');
            },
            child: const Text('홈으로'),
          ),
        ],
      ),
    );
    
    // 포인트 추가
    context.read<AppProvider>().addPoints(_lesson.points);
  }
  
  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('도움말'),
        content: const Text(
          '이 레슨에서는 한국어 단어와 표현을 배웁니다.\n\n'
          '1. 한국어 텍스트를 읽어보세요\n'
          '2. 번역을 확인하세요\n'
          '3. 오디오를 들어보세요\n'
          '4. 연습 문제를 풀어보세요\n\n'
          '왼쪽으로 스와이프하면 이전, 오른쪽으로 스와이프하면 다음으로 이동합니다.',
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
