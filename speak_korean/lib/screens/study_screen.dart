import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_tts/flutter_tts.dart';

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
  late FlutterTts _tts;
  bool _ttsReady = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _initializeConversation();
    _initTts();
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
    // Auto TTS on first script
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _speakCurrentScript();
    });
  }

  String _getCurrentScript() {
    final appProvider = context.read<AppProvider>();
    final scriptKey = 'script_${_currentScriptIndex + 1}';

    // 한국어 대사는 ""로 묶어서 표시
    final koreanScript = appProvider.getKoreanScript(scriptKey);
    final scriptPrompt = appProvider.getScriptPrompt(scriptKey);

    return '${scriptPrompt} "${koreanScript}"';
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _waveController.dispose();
    if (_ttsReady) {
      _tts.stop();
    }
    super.dispose();
  }

  Future<void> _initTts() async {
    _tts = FlutterTts();
    await _tts.setVolume(1.0);
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
    _ttsReady = true;
  }

  String _localeFor(String lang) {
    switch (lang) {
      case 'ko':
        return 'ko-KR';
      case 'en':
        return 'en-US';
      case 'vi':
        return 'vi-VN';
      case 'th':
        return 'th-TH';
      case 'id':
        return 'id-ID';
      default:
        return 'ko-KR';
    }
  }

  Future<void> _speakCurrentScript() async {
    if (!_ttsReady || !mounted) return;
    final appProvider = context.read<AppProvider>();
    final scriptKey = 'script_${_currentScriptIndex + 1}';
    final prompt = appProvider.getScriptPrompt(scriptKey);
    final korean = appProvider.getKoreanScript(scriptKey);
    try {
      await _tts.stop();
      await _tts.setLanguage(_localeFor(appProvider.selectedLanguage));
      if (prompt.isNotEmpty) {
        await _tts.speak(prompt);
      }
      // Slight gap then speak Korean line
      await Future.delayed(const Duration(milliseconds: 350));
      await _tts.setLanguage('ko-KR');
      if (korean.isNotEmpty) {
        await _tts.speak(korean);
      }
    } catch (_) {}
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
              appProvider.getText('study'),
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
                          appProvider.getText('progress'),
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
                            '${_currentScriptIndex + 1} / 6',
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
                      value: (_currentScriptIndex + 1) / 6,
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
                    SizedBox(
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

                    const SizedBox(height: 16),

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
                      _isRecording
                          ? context.read<AppProvider>().getText('recording')
                          : context.read<AppProvider>().getText('hold_to_record'),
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
                      _buildActionButton(Icons.volume_up, appProvider.getText('listen'), Colors.blue[400]!),
                      const SizedBox(width: 8),
                      _buildActionButton(Icons.text_fields, appProvider.getText('translate'), Colors.green[400]!),
                      const SizedBox(width: 8),
                      _buildActionButton(Icons.visibility_off, appProvider.getText('hide'), Colors.orange[400]!),
                      const Spacer(),
                      _buildActionButton(Icons.bookmark_border, appProvider.getText('save'), Colors.purple[400]!),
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
                      _buildActionButton(Icons.replay, appProvider.getText('retry'), Colors.blue[400]!),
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
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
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
        if (mounted && _currentScriptIndex < 5) {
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
            Text(context.read<AppProvider>().getText('pronunciation_improvement_needed')),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(context.read<AppProvider>().getText('pronunciation_issue')),
            const SizedBox(height: 8),
            Text(context.read<AppProvider>().getText('try_again_message')),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text(context.read<AppProvider>().getText('retry')),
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
    _speakCurrentScript();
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
            Text(context.read<AppProvider>().getText('practice_complete_title')),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(context.read<AppProvider>().getText('practice_complete_message_1')),
            const SizedBox(height: 8),
            Text(context.read<AppProvider>().getText('practice_complete_message_2')),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: Text(context.read<AppProvider>().getText('complete')),
          ),
        ],
      ),
    );
  }
}