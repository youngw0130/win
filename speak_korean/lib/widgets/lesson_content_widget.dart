import 'package:flutter/material.dart';
import '../models/lesson.dart';

class LessonContentWidget extends StatefulWidget {
  final LessonContent content;
  final VoidCallback onNext;
  
  const LessonContentWidget({
    super.key,
    required this.content,
    required this.onNext,
  });

  @override
  State<LessonContentWidget> createState() => _LessonContentWidgetState();
}

class _LessonContentWidgetState extends State<LessonContentWidget> {
  String? _selectedAnswer;
  bool _showResult = false;
  bool _isCorrect = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          // 콘텐츠 타입에 따른 아이콘
          Icon(
            _getContentIcon(widget.content.type),
            size: 64,
            color: _getContentColor(widget.content.type),
          ),
          
          const SizedBox(height: 24),
          
          // 한국어 텍스트
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.blue[200]!),
            ),
            child: Column(
              children: [
                Text(
                  '한국어',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Colors.blue[700],
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.content.koreanText,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[800],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // 번역
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Column(
              children: [
                Text(
                  '번역',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Colors.grey[700],
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.content.translation,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.grey[800],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // 오디오 재생 버튼 (있는 경우)
          if (widget.content.audioUrl != null) ...[
            ElevatedButton.icon(
              onPressed: () {
                // 오디오 재생 로직
                _playAudio();
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text('발음 듣기'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[600],
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
          ],
          
          // 연습 문제 (있는 경우)
          if (widget.content.type == 'practice' && widget.content.options != null) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.orange[200]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '연습 문제',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.orange[800],
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...widget.content.options!.map((option) => RadioListTile<String>(
                    title: Text(option),
                    value: option,
                    groupValue: _selectedAnswer,
                    onChanged: _showResult ? null : (value) {
                      setState(() {
                        _selectedAnswer = value;
                      });
                    },
                  )),
                  const SizedBox(height: 16),
                  if (!_showResult)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _selectedAnswer == null ? null : _checkAnswer,
                        child: const Text('정답 확인'),
                      ),
                    ),
                  if (_showResult) ...[
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _isCorrect ? Colors.green[50] : Colors.red[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _isCorrect ? Colors.green[200]! : Colors.red[200]!,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _isCorrect ? Icons.check_circle : Icons.cancel,
                            color: _isCorrect ? Colors.green[600] : Colors.red[600],
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _isCorrect ? '정답입니다!' : '틀렸습니다.',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: _isCorrect ? Colors.green[700] : Colors.red[700],
                                  ),
                                ),
                                if (widget.content.explanation != null) ...[
                                  const SizedBox(height: 8),
                                  Text(
                                    widget.content.explanation!,
                                    style: TextStyle(
                                      color: _isCorrect ? Colors.green[600] : Colors.red[600],
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: widget.onNext,
                        child: const Text('다음'),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ] else ...[
            // 일반 콘텐츠인 경우 다음 버튼
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: widget.onNext,
                child: const Text('다음'),
              ),
            ),
          ],
        ],
      ),
    );
  }
  
  IconData _getContentIcon(String type) {
    switch (type) {
      case 'vocabulary':
        return Icons.translate;
      case 'dialogue':
        return Icons.chat_bubble;
      case 'grammar':
        return Icons.book;
      case 'practice':
        return Icons.quiz;
      default:
        return Icons.school;
    }
  }
  
  Color _getContentColor(String type) {
    switch (type) {
      case 'vocabulary':
        return Colors.blue;
      case 'dialogue':
        return Colors.green;
      case 'grammar':
        return Colors.purple;
      case 'practice':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
  
  void _playAudio() {
    // TODO: 실제 오디오 재생 로직 구현
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('오디오 재생 기능은 준비 중입니다.'),
      ),
    );
  }
  
  void _checkAnswer() {
    if (_selectedAnswer == null) return;
    
    setState(() {
      _showResult = true;
      _isCorrect = _selectedAnswer == widget.content.correctAnswer;
    });
  }
}
