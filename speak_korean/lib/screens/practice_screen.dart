import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import '../widgets/practice_card.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  int _currentIndex = 0;
  int _score = 0;
  bool _showResult = false;
  
  final List<Map<String, dynamic>> _practiceQuestions = [
    {
      'question': '상사가 "일해라"라고 했을 때의 의미는?',
      'options': ['Work!', 'Hurry up!', 'Good job!', 'Stop!'],
      'correctAnswer': 0,
      'explanation': '"일해라"는 "Work!"를 의미하는 지시어입니다.',
      'category': 'workplace',
    },
    {
      'question': '"뭐하노"는 어떤 지역의 사투리인가요?',
      'options': ['서울', '부산', '대구', '광주'],
      'correctAnswer': 1,
      'explanation': '"뭐하노"는 부산 지역에서 사용되는 사투리로 "뭐해?"를 의미합니다.',
      'category': 'dialect',
    },
    {
      'question': '공장에서 "빨리해라"라고 들었을 때 어떻게 해야 하나요?',
      'options': ['천천히 하기', '빠르게 하기', '그만두기', '휴식하기'],
      'correctAnswer': 1,
      'explanation': '"빨리해라"는 "Hurry up!"을 의미하므로 빠르게 일을 해야 합니다.',
      'category': 'workplace',
    },
    {
      'question': '"고맙수다"의 표준어는 무엇인가요?',
      'options': ['고맙습니다', '감사합니다', '고마워요', '모두 해당'],
      'correctAnswer': 3,
      'explanation': '"고맙수다"는 사투리로, 표준어로는 "고맙습니다", "감사합니다", "고마워요" 모두 사용할 수 있습니다.',
      'category': 'dialect',
    },
  ];

  @override
  Widget build(BuildContext context) {
    if (_showResult) {
      return _buildResultScreen();
    }
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('연습 문제'),
        actions: [
          Text(
            '${_currentIndex + 1}/${_practiceQuestions.length}',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          // 진행률 표시
          LinearProgressIndicator(
            value: (_currentIndex + 1) / _practiceQuestions.length,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(
              Colors.blue[600]!,
            ),
          ),
          
          // 점수 표시
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.blue[50],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star, color: Colors.amber[600]),
                const SizedBox(width: 8),
                Text(
                  '현재 점수: $_score점',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[800],
                  ),
                ),
              ],
            ),
          ),
          
          // 문제 표시
          Expanded(
            child: PracticeCard(
              question: _practiceQuestions[_currentIndex],
              onAnswerSelected: _checkAnswer,
            ),
          ),
        ],
      ),
    );
  }
  
  void _checkAnswer(int selectedIndex) {
    final question = _practiceQuestions[_currentIndex];
    final isCorrect = selectedIndex == question['correctAnswer'];
    
    if (isCorrect) {
      _score += 10;
    }
    
    // 결과 표시
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isCorrect ? Icons.check_circle : Icons.cancel,
              color: isCorrect ? Colors.green : Colors.red,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                isCorrect ? '정답입니다!' : '틀렸습니다.',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isCorrect ? Colors.green[700] : Colors.red[700],
                ),
              ),
            ),
          ],
        ),
        backgroundColor: isCorrect ? Colors.green[50] : Colors.red[50],
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: '다음',
          onPressed: () {
            _nextQuestion();
          },
        ),
      ),
    );
    
    // 2초 후 자동으로 다음 문제로
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        _nextQuestion();
      }
    });
  }
  
  void _nextQuestion() {
    if (_currentIndex < _practiceQuestions.length - 1) {
      setState(() {
        _currentIndex++;
      });
    } else {
      setState(() {
        _showResult = true;
      });
    }
  }
  
  Widget _buildResultScreen() {
    final percentage = (_score / (_practiceQuestions.length * 10)) * 100;
    final grade = _getGrade(percentage);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('연습 완료'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _getGradeIcon(grade),
                size: 100,
                color: _getGradeColor(grade),
              ),
              const SizedBox(height: 24),
              Text(
                grade,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: _getGradeColor(grade),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                '최종 점수: $_score점',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '정답률: ${percentage.toStringAsFixed(1)}%',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _currentIndex = 0;
                          _score = 0;
                          _showResult = false;
                        });
                      },
                      child: const Text('다시 연습'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text('홈으로'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  String _getGrade(double percentage) {
    if (percentage >= 90) return 'A+';
    if (percentage >= 80) return 'A';
    if (percentage >= 70) return 'B+';
    if (percentage >= 60) return 'B';
    if (percentage >= 50) return 'C+';
    if (percentage >= 40) return 'C';
    return 'D';
  }
  
  IconData _getGradeIcon(String grade) {
    if (grade.startsWith('A')) return Icons.celebration;
    if (grade.startsWith('B')) return Icons.thumb_up;
    if (grade.startsWith('C')) return Icons.sentiment_satisfied;
    return Icons.sentiment_dissatisfied;
  }
  
  Color _getGradeColor(String grade) {
    if (grade.startsWith('A')) return Colors.green;
    if (grade.startsWith('B')) return Colors.blue;
    if (grade.startsWith('C')) return Colors.orange;
    return Colors.red;
  }
}
