import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../providers/app_provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentStep = 0;
  final PageController _pageController = PageController();
  
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  
  void _nextStep() {
    if (_currentStep < 5) { // 총 6단계 (0-5)
      setState(() {
        _currentStep++;
      });
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // 온보딩 완료
      context.read<AppProvider>().setOnboardingCompleted();
      context.go('/main');
    }
  }
  
  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
  
  void _goToStep(int step) {
    setState(() {
      _currentStep = step;
    });
    _pageController.animateToPage(
      step,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
  
  @override
  Widget build(BuildContext context) {
    final appProvider = context.watch<AppProvider>();
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // 진행률 표시
            Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${_currentStep + 1} / 6',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[600],
                        ),
                      ),
                      if (_currentStep > 0)
                        TextButton(
                          onPressed: _previousStep,
                          child: Text(
                            appProvider.getText('previous'),
                            style: TextStyle(color: Colors.blue[600]),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: (_currentStep + 1) / 6,
                    backgroundColor: Colors.grey[300],
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Colors.blue[600]!,
                    ),
                  ),
                ],
              ),
            ),
            
            // 단계별 콘텐츠
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentStep = index;
                  });
                },
                itemCount: 6,
                itemBuilder: (context, index) {
                  return _buildStepContent(index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildStepContent(int step) {
    switch (step) {
      case 0:
        return _buildLanguageSelection();
      case 1:
        return _buildWorkplaceSelection();
      case 2:
        return _buildDailyLifeSelection();
      case 3:
        return _buildJobSelection();
      case 4:
        return _buildDialectSelection();
      case 5:
        return _buildLevelSelection();
      default:
        return _buildLanguageSelection();
    }
  }
  
  Widget _buildLanguageSelection() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final languages = [
          {'code': 'ko', 'name': '한국어', 'native': '한국어', 'flag': '🇰🇷'},
          {'code': 'en', 'name': 'English', 'native': 'English', 'flag': '🇺🇸'},
          {'code': 'vi', 'name': 'Tiếng Việt', 'native': 'Tiếng Việt', 'flag': '🇻🇳'},
          {'code': 'th', 'name': 'ไทย', 'native': 'ไทย', 'flag': '🇹🇭'},
          {'code': 'id', 'name': 'Bahasa Indonesia', 'native': 'Bahasa Indonesia', 'flag': '🇮🇩'},
        ];
        
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              
              // 제목
              Text(
                appProvider.getText('select_language'),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[800],
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 16),
              
              // 설명
              Text(
                appProvider.getText('select_language_description'),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 48),
              
              // 언어 선택 옵션들
              ...languages.map((language) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: RadioListTile<String>(
                  title: Row(
                    children: [
                      Text(
                        language['flag']!,
                        style: const TextStyle(fontSize: 24),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        language['name']!,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  subtitle: Text(
                    language['native']!,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
                  value: language['code']!,
                  groupValue: appProvider.selectedLanguage,
                  onChanged: (value) {
                    if (value != null) {
                      appProvider.setSelectedLanguage(value);
                    }
                  },
                  activeColor: Colors.blue[600],
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  tileColor: Colors.grey[50],
                ),
              )).toList(),
              
              const SizedBox(height: 48),
              
              // 다음 버튼
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: appProvider.selectedLanguage.isNotEmpty
                      ? () {
                          _nextStep();
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[600],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    appProvider.getText('next'),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  
  Widget _buildWorkplaceSelection() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final industries = [
          {'code': 'agriculture', 'icon': Icons.agriculture},
          {'code': 'fishing', 'icon': Icons.water},
          {'code': 'manufacturing', 'icon': Icons.factory},
          {'code': 'construction', 'icon': Icons.construction},
        ];
        
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              
              // 제목
              Text(
                appProvider.getText('select_industry'),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[800],
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 16),
              
              // 설명
              Text(
                appProvider.getText('select_industry_description'),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 48),
              
              // 업종 선택 옵션들
              ...industries.map((industry) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: RadioListTile<String>(
                  title: Row(
                    children: [
                      Icon(
                        industry['icon'] as IconData,
                        color: Colors.blue[600],
                        size: 24,
                      ),
                      const SizedBox(width: 16),
                      Text(
                        appProvider.getText(industry['code'] as String),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  value: industry['code'] as String,
                  groupValue: appProvider.selectedIndustry,
                  onChanged: (value) {
                    if (value != null) {
                      appProvider.setSelectedIndustry(value);
                    }
                  },
                  activeColor: Colors.blue[600],
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  tileColor: Colors.grey[50],
                ),
              )).toList(),
              
              const SizedBox(height: 48),
              
              // 다음 버튼
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: appProvider.selectedIndustry.isNotEmpty
                      ? () {
                          _nextStep();
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[600],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    appProvider.getText('next'),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  
  Widget _buildDailyLifeSelection() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final categories = [
          {'code': 'medical', 'icon': Icons.medical_services, 'color': Colors.red},
          {'code': 'admin', 'icon': Icons.admin_panel_settings, 'color': Colors.blue},
          {'code': 'culture', 'icon': Icons.movie, 'color': Colors.purple},
          {'code': 'finance', 'icon': Icons.account_balance_wallet, 'color': Colors.green},
          {'code': 'transport', 'icon': Icons.directions_car, 'color': Colors.orange},
        ];
        
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              
              // 제목
              Text(
                appProvider.getText('select_daily_categories'),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[800],
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 16),
              
              // 설명
              Text(
                appProvider.getText('select_daily_categories_description'),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 48),
              
              // 카테고리 선택 옵션들
              ...categories.map((category) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: CheckboxListTile(
                  title: Row(
                    children: [
                      Icon(
                        category['icon'] as IconData,
                        color: category['color'] as Color,
                        size: 24,
                      ),
                      const SizedBox(width: 16),
                      Text(
                        appProvider.getText(category['code'] as String),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  value: appProvider.selectedDailyCategories.contains(category['code'] as String),
                  onChanged: (value) {
                    // 현재는 단일 선택으로 구현 (의료건강 선택 예정)
                    if (value == true) {
                      appProvider.setSelectedDailyCategories([category['code'] as String]);
                    }
                  },
                  activeColor: Colors.blue[600],
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  tileColor: Colors.grey[50],
                ),
              )).toList(),
              
              const SizedBox(height: 48),
              
              // 다음 버튼
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: appProvider.selectedDailyCategories.isNotEmpty
                      ? () {
                          _nextStep();
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[600],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    appProvider.getText('next'),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  
  Widget _buildJobSelection() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final jobs = [
          {'code': 'formwork', 'icon': Icons.handyman},
          {'code': 'plumbing', 'icon': Icons.plumbing},
          {'code': 'carpentry', 'icon': Icons.handyman},
          {'code': 'rebar', 'icon': Icons.construction},
          {'code': 'scaffolding', 'icon': Icons.stairs},
          {'code': 'stonework', 'icon': Icons.square},
          {'code': 'painting', 'icon': Icons.brush},
          {'code': 'bricklaying', 'icon': Icons.square},
          {'code': 'tiling', 'icon': Icons.square},
          {'code': 'concrete', 'icon': Icons.construction},
        ];
        
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              
              // 제목
              Text(
                appProvider.getText('select_job'),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[800],
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 16),
              
              // 설명
              Text(
                appProvider.getText('select_job_description'),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 48),
              
              // 직종 선택 옵션들
              ...jobs.map((job) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: RadioListTile<String>(
                  title: Row(
                    children: [
                      Icon(
                        job['icon'] as IconData,
                        color: Colors.blue[600],
                        size: 24,
                      ),
                      const SizedBox(width: 16),
                      Text(
                        appProvider.getText(job['code'] as String),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  value: job['code'] as String,
                  groupValue: appProvider.selectedJob,
                  onChanged: (value) {
                    if (value != null) {
                      appProvider.setSelectedJob(value);
                    }
                  },
                  activeColor: Colors.blue[600],
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  tileColor: Colors.grey[50],
                ),
              )).toList(),
              
              const SizedBox(height: 48),
              
              // 다음 버튼
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: appProvider.selectedJob.isNotEmpty
                      ? () {
                          _nextStep();
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[600],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    appProvider.getText('next'),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  
  Widget _buildDialectSelection() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final dialects = [
          {'code': 'standard'},
          {'code': 'gyeonggi'},
          {'code': 'gangwon'},
          {'code': 'jeolla'},
          {'code': 'western_gyeongnam'},
          {'code': 'gyeongsang'},
          {'code': 'chungcheong'},
          {'code': 'jeju'},
        ];
        
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              
              // 제목
              Text(
                appProvider.getText('select_dialect'),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[800],
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 16),
              
              // 설명
              Text(
                appProvider.getText('select_dialect_description'),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 48),
              
              // 사투리 선택 옵션들
              ...dialects.map((dialect) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: RadioListTile<String>(
                  title: Text(
                    appProvider.getText(dialect['code'] as String),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  subtitle: Text(appProvider.getText('region_${dialect['code']}')),
                  value: dialect['code'] as String,
                  groupValue: appProvider.selectedDialect,
                  onChanged: (value) {
                    if (value != null) {
                      appProvider.setSelectedDialect(value);
                    }
                  },
                  activeColor: Colors.blue[600],
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  tileColor: Colors.grey[50],
                ),
              )).toList(),
              
              const SizedBox(height: 48),
              
              // 다음 버튼
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: appProvider.selectedDialect.isNotEmpty
                      ? () {
                          _nextStep();
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[600],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    appProvider.getText('next'),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  
  Widget _buildLevelSelection() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final levels = [
          {'code': 'beginner'},
          {'code': 'elementary'},
          {'code': 'intermediate'},
          {'code': 'advanced'},
          {'code': 'expert'},
        ];
        
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              
              // 제목
              Text(
                appProvider.getText('select_level'),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[800],
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 16),
              
              // 설명
              Text(
                appProvider.getText('select_level_description'),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 48),
              
              // 수준 선택 옵션들
              ...levels.map((level) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: RadioListTile<String>(
                  title: Text(
                    appProvider.getText(level['code'] as String),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  subtitle: Text(appProvider.getText('${level['code']}_description')),
                  value: level['code'] as String,
                  groupValue: appProvider.selectedLevel,
                  onChanged: (value) {
                    if (value != null) {
                      appProvider.setSelectedLevel(value);
                    }
                  },
                  activeColor: Colors.blue[600],
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  tileColor: Colors.grey[50],
                ),
              )).toList(),
              
              const SizedBox(height: 48),
              
              // 완료 버튼
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: appProvider.selectedLevel.isNotEmpty
                      ? () {
                          _nextStep();
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[600],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    appProvider.getText('start_learning'),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  
  void _handleNextStep(AppProvider appProvider) {
    if (_currentStep < 5) {
      setState(() {
        _currentStep++;
      });
    } else {
      // 온보딩 완료
      appProvider.setOnboardingCompleted();
      context.go('/main');
    }
  }
}
