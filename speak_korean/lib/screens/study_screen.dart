import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';

class StudyScreen extends StatefulWidget {
  const StudyScreen({super.key});

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> with TickerProviderStateMixin {
  int _currentScriptIndex = 0;
  bool _isRecording = false;
  bool _isPlaying = false;
  bool _showFeedback = false;
  String _feedbackMessage = '';
  Color _feedbackColor = Colors.grey;
  List<Map<String, dynamic>> _conversationHistory = [];
  late AnimationController _pulseController;
  late AnimationController _waveController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _waveAnimation;
  
  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _initializeConversation();
  }
  
  void _initializeAnimations() {
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _waveController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    
    _waveAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _waveController, curve: Curves.easeInOut),
    );
    
    _pulseController.repeat(reverse: true);
    _waveController.repeat();
  }
  
  void _initializeConversation() {
    _conversationHistory = [
      {
        'type': 'ai',
        'content': _getCurrentScript(),
        'timestamp': DateTime.now(),
      }
    ];
  }
  
  String _getCurrentScript() {
    final appProvider = context.read<AppProvider>();
    final scriptKey = 'script_${_currentScriptIndex + 1}';
    
    // 한국어 대사와 설정 언어 프롬프트를 조합
    final koreanScript = appProvider.getKoreanScript(scriptKey);
    final scriptPrompt = appProvider.getScriptPrompt(scriptKey);
    
    // 한국어 대사는 ""로 묶어서 표시
    return '${scriptPrompt} "${koreanScript}"';
  }
  
  @override
  void dispose() {
    _pulseController.dispose();
    _waveController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        return Scaffold(
          backgroundColor: Colors.grey[50],
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(Icons.arrow_back, color: Colors.grey),
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: Text(
              '자유 토픽 롤플레이',
              style: TextStyle(
                color: Colors.grey[800],
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.more_horiz,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          body: Column(
            children: [
              // 진행률 표시
              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '진행 상황',
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${_currentScriptIndex + 1} / 5',
                            style: TextStyle(
                              color: Colors.blue[700],
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: (_currentScriptIndex + 1) / 5,
                      backgroundColor: Colors.grey[200],
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.blue[400]!,
                      ),
                      minHeight: 8,
                    ),
                  ],
                ),
              ),
              
              // 대화 히스토리
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: ListView.builder(
                    itemCount: _conversationHistory.length,
                    itemBuilder: (context, index) {
                      final message = _conversationHistory[index];
                      return _buildMessageBubble(message, appProvider);
                    },
                  ),
                ),
              ),
              
              // 녹음 컨트롤
              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 20,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // 음성 파형 표시
                    Container(
                      height: 60,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(12, (index) {
                          final height = _isRecording 
                              ? 20.0 + (index % 4) * 15.0 + (_waveAnimation.value * 10)
                              : 8.0;
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            width: 6,
                            height: height,
                            decoration: BoxDecoration(
                              color: _isRecording ? Colors.blue[400] : Colors.grey[300],
                              borderRadius: BorderRadius.circular(3),
                            ),
                          );
                        }),
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // 녹음 버튼
                    GestureDetector(
                      onTapDown: (_) => _startRecording(),
                      onTapUp: (_) => _stopRecording(),
                      onTapCancel: () => _stopRecording(),
                      child: AnimatedBuilder(
                        animation: _pulseAnimation,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _isRecording ? _pulseAnimation.value : 1.0,
                            child: Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: _isRecording ? Colors.red[400] : Colors.blue[500],
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: (_isRecording ? Colors.red : Colors.blue).withOpacity(0.3),
                                    spreadRadius: _isRecording ? 10 : 5,
                                    blurRadius: 20,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Icon(
                                _isRecording ? Icons.stop : Icons.mic,
                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    Text(
                      _isRecording ? '녹음 중...' : '마이크를 길게 눌러 녹음',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  
  Widget _buildMessageBubble(Map<String, dynamic> message, AppProvider appProvider) {
    final isAI = message['type'] == 'ai';
    final content = message['content'] as String;
    final timestamp = message['timestamp'] as DateTime;
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: isAI ? MainAxisAlignment.start : MainAxisAlignment.end,
        children: [
          if (isAI) ...[
            // AI 메시지
            Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    content,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[800],
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _buildActionButton(Icons.volume_up, '듣기', Colors.blue[400]!),
                      const SizedBox(width: 8),
                      _buildActionButton(Icons.text_fields, '번역', Colors.green[400]!),
                      const SizedBox(width: 8),
                      _buildActionButton(Icons.visibility_off, '숨기기', Colors.orange[400]!),
                      const Spacer(),
                      _buildActionButton(Icons.bookmark_border, '저장', Colors.purple[400]!),
                    ],
                  ),
                ],
              ),
            ),
          ] else ...[
            // 사용자 메시지
            if (message['isCorrect'] == true)
              Container(
                margin: const EdgeInsets.only(right: 8),
                child: Icon(
                  Icons.check_circle,
                  color: Colors.green[500],
                  size: 24,
                ),
              ),
            Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.blue[200]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    content,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.blue[800],
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildActionButton(Icons.replay, '다시', Colors.blue[400]!),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
  
  Widget _buildActionButton(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: color, size: 18),
    );
  }
  
  void _startRecording() {
    setState(() {
      _isRecording = true;
    });
    _waveController.repeat();
  }
  
  void _stopRecording() {
    setState(() {
      _isRecording = false;
    });
    _waveController.stop();
    
    // 녹음 완료 후 피드백 제공
    _provideFeedback();
  }
  
  void _provideFeedback() {
    // 랜덤 피드백 생성 (실제로는 음성 인식 결과에 따라)
    final random = DateTime.now().millisecondsSinceEpoch % 100;
    final isCorrect = random > 30; // 70% 확률로 정답
    
    if (isCorrect) {
      // 정답인 경우
      setState(() {
        _conversationHistory.add({
          'type': 'user',
          'content': _getCurrentKoreanScript(),
          'timestamp': DateTime.now(),
          'isCorrect': true,
        });
      });
      
      // 다음 스크립트로 이동
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted && _currentScriptIndex < 4) {
          _nextScript();
        } else if (mounted) {
          _showPracticeComplete();
        }
      });
    } else {
      // 오답인 경우 피드백 제공
      _showFeedbackDialog();
    }
  }
  
  void _showFeedbackDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Icon(Icons.info_outline, color: Colors.orange[600]),
            const SizedBox(width: 8),
            Text('발음 개선 필요'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('발음에 약간의 문제가 있어요.'),
            const SizedBox(height: 8),
            Text('다시 한 번 시도해보세요!'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text('다시 시도'),
          ),
        ],
      ),
    );
  }
  
  String _getCurrentKoreanScript() {
    final appProvider = context.read<AppProvider>();
    final scriptKey = 'script_${_currentScriptIndex + 1}';
    return appProvider.getKoreanScript(scriptKey);
  }
  
  void _nextScript() {
    setState(() {
      _currentScriptIndex++;
      
      // AI의 다음 메시지 추가
      _conversationHistory.add({
        'type': 'ai',
        'content': _getCurrentScript(),
        'timestamp': DateTime.now(),
      });
    });
  }
  
  void _showPracticeComplete() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Icon(Icons.celebration, color: Colors.green[600]),
            const SizedBox(width: 8),
            Text('연습 완료!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('오늘의 모든 연습을 완료했습니다!'),
            const SizedBox(height: 8),
            Text('정말 잘했어요! 🎉'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: const Text('완료'),
          ),
        ],
      ),
    );
  }
}
