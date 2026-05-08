import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/services/preferences_service.dart';
import 'package:safe_allergy/screens/terms/terms_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool _obscurePassword = true;
  bool _isLoading = false;
  bool _isLoginMode = false; // false = Sign Up, true = Log In

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final l10n = AppLocalizations.of(context)!;

    if (name.isEmpty) {
      _showError(l10n.enterFullNameError);
      return;
    }
    if (email.isEmpty || password.isEmpty) {
      _showError(l10n.enterEmailPassError);
      return;
    }

    setState(() => _isLoading = true);

    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      // Save the display name on the newly created user
      await credential.user?.updateDisplayName(name);
      // Mark onboarding as seen if user is signing up/logging in
      PreferencesService.hasSeenOnboarding = true;
      // Pop back to root so the StreamBuilder in main.dart can show HomeScreen.
      if (mounted) Navigator.of(context).popUntil((route) => route.isFirst);
    } on FirebaseAuthException catch (e) {
      debugPrint('Signup error: ${e.code} - ${e.message}');
      _showError(_friendlyError(e.code));
    } catch (e) {
      debugPrint('Unexpected error: $e');
      _showError(l10n.somethingWentWrong);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _signIn() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final l10n = AppLocalizations.of(context)!;

    if (email.isEmpty || password.isEmpty) {
      _showError(l10n.enterEmailPassError);
      return;
    }

    setState(() => _isLoading = true);

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      // Mark onboarding as seen if user is signing up/logging in
      PreferencesService.hasSeenOnboarding = true;
      // Pop back to root so the StreamBuilder in main.dart can show HomeScreen.
      if (mounted) Navigator.of(context).popUntil((route) => route.isFirst);
    } on FirebaseAuthException catch (e) {
      debugPrint('Signin error: ${e.code} - ${e.message}');
      _showError(_friendlyError(e.code));
    } catch (e) {
      debugPrint('Unexpected error: $e');
      _showError(l10n.somethingWentWrong);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _toggleMode() {
    setState(() {
      _isLoginMode = !_isLoginMode;
      // Clear fields and errors when switching modes
      _nameController.clear();
      _emailController.clear();
      _passwordController.clear();
    });
  }

  String _friendlyError(String code) {
    if (!mounted) return '';
    final l10n = AppLocalizations.of(context)!;
    switch (code) {
      // Sign-up errors
      case 'email-already-in-use':
        return l10n.emailInUseError;
      case 'weak-password':
        return l10n.weakPasswordError;
      case 'operation-not-allowed':
        return 'يرجى تفعيل خيار التسجيل بالبريد الإلكتروني من لوحة تحكم Firebase';
      // Login errors
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return l10n.incorrectEmailPassError;
      case 'user-disabled':
        return l10n.accountDisabledError;
      case 'too-many-requests':
        return l10n.tooManyRequestsError;
      // Shared
      case 'invalid-email':
        return l10n.invalidEmailError;
      case 'network-request-failed':
        return 'يرجى التحقق من اتصال الإنترنت';
      case 'channel-error':
        return 'حدث خطأ في الاتصال بالخدمة';
      default:
        return '${l10n.somethingWentWrong} ($code)';
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showPlaceholderDialog(String title) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: const Text('هذا النص هو مثال لمساحة محتوى سياسة الخصوصية أو شروط الخدمة. سيتم استبداله بالمحتوى الفعلي لاحقاً.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              // App Logo
              Center(
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/app_icon.png',
                    width: 72,
                    height: 72,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'حساسية آمنة',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.eatWithConfidence,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Color(0xFF64748B)),
              ),

              const SizedBox(height: 40),

              Text(
                _isLoginMode ? l10n.welcomeBack : l10n.createAccount,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  _isLoginMode ? l10n.signInSubtitle : l10n.joinCommunity,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF64748B),
                    height: 1.4,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Full Name field — only shown in Sign Up mode
              if (!_isLoginMode) ...[
                Text(
                  l10n.fullName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF334155),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _nameController,
                  keyboardType: TextInputType.name,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  enabled: !_isLoading,
                  decoration: InputDecoration(
                    hintText: l10n.fullNameHint,
                    hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                    prefixIcon: const Icon(
                      Icons.person_outline,
                      color: Color(0xFF94A3B8),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF13EC5B),
                        width: 2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],

              // Email field
              Text(
                l10n.emailAddress,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF334155),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                enabled: !_isLoading,
                decoration: InputDecoration(
                  hintText: l10n.emailPlaceholder,
                  hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                  prefixIcon: const Icon(
                    Icons.email_outlined,
                    color: Color(0xFF94A3B8),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color(0xFF13EC5B),
                      width: 2,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Password field
              Text(
                l10n.password,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF334155),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                textInputAction: TextInputAction.done,
                enabled: !_isLoading,
                onSubmitted: (_) => _isLoginMode ? _signIn() : _signUp(),
                decoration: InputDecoration(
                  hintText: '••••••••',
                  hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                  prefixIcon: const Icon(
                    Icons.lock_outline,
                    color: Color(0xFF94A3B8),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: const Color(0xFF94A3B8),
                    ),
                    onPressed: () {
                      setState(() => _obscurePassword = !_obscurePassword);
                    },
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color(0xFF13EC5B),
                      width: 2,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Submit Button
              ElevatedButton(
                onPressed: _isLoading
                    ? null
                    : (_isLoginMode ? _signIn : _signUp),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isLoginMode ? Colors.white : const Color(0xFF13EC5B),
                  foregroundColor: const Color(0xFF13EC5B),
                  side: _isLoginMode ? const BorderSide(color: Color(0xFF13EC5B), width: 2) : BorderSide.none,
                  disabledBackgroundColor: const Color(
                    0xFF13EC5B,
                  ).withValues(alpha: 0.6),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Color(0xFF0F172A),
                          ),
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _isLoginMode ? l10n.logInText : l10n.signUp,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: _isLoginMode ? const Color(0xFF13EC5B) : const Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward,
                            color: _isLoginMode ? const Color(0xFF13EC5B) : const Color(0xFF0F172A),
                            size: 18,
                          ),
                        ],
                      ),
              ),

              const SizedBox(height: 12),
              // Terms & Privacy with clickable links
              _buildTermsPrivacyText(l10n),
              const SizedBox(height: 24),

              // Toggle between Sign Up and Log In
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _isLoginMode
                        ? '${l10n.dontHaveAccount} '
                        : '${l10n.alreadyHaveAccount} ',
                    style: const TextStyle(
                      color: Color(0xFF64748B),
                      fontSize: 14,
                    ),
                  ),
                  GestureDetector(
                    onTap: _isLoading ? null : _toggleMode,
                    child: Text(
                      _isLoginMode ? l10n.signUp : l10n.logInText,
                      style: const TextStyle(
                        color: Color(0xFF13EC5B),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 48),

              // Secure & Private Info Box
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFDCFCE7)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.verified_user,
                      color: Color(0xFF13EC5B),
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.securePrivate,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l10n.securePrivateDesc,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF64748B),
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Three images row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildImagePlaceholder('assets/images/placeholder_1.png'),
                  const SizedBox(width: 12),
                  _buildImagePlaceholder('assets/images/placeholder_2.png'),
                  const SizedBox(width: 12),
                  _buildImagePlaceholder('assets/images/placeholder_3.png'),
                ],
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTermsPrivacyText(AppLocalizations l10n) {
    final fullText = l10n.termsPrivacyText;
    
    // Arabic specific phrases from app_ar.arb
    const termsAr = 'شروط الخدمة';
    const termsAr2 = 'شروط الاستخدام';
    const privacyAr = 'سياسة الخصوصية';
    
    // English specific phrases from app_en.arb
    const termsEn = 'Terms of Service';
    const privacyEn = 'Privacy Policy';

    // Find indices for current locale
    int termsStart = fullText.indexOf(termsAr);
    if (termsStart == -1) termsStart = fullText.indexOf(termsAr2);
    if (termsStart == -1) termsStart = fullText.indexOf(termsEn);
    
    int privacyStart = fullText.indexOf(privacyAr);
    if (privacyStart == -1) privacyStart = fullText.indexOf(privacyEn);

    // If we can't find them, fall back to simple text
    if (termsStart == -1 || privacyStart == -1) {
      return Text(
        fullText,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8)),
      );
    }

    final String termsString = termsStart != -1 
        ? (fullText.contains(termsAr) ? termsAr : (fullText.contains(termsAr2) ? termsAr2 : termsEn)) 
        : '';
    final String privacyString = privacyStart != -1 ? (fullText.contains(privacyAr) ? privacyAr : privacyEn) : '';

    // Logic to split the string into parts for RichText
    // Note: This is a simplified approach assuming terms comes before privacy or vice versa
    List<TextSpan> spans = [];
    
    // Sort the phrases by their position in the string
    var phrases = [
      {'text': termsString, 'start': termsStart, 'title': 'شروط الخدمة'},
      {'text': privacyString, 'start': privacyStart, 'title': 'سياسة الخصوصية'}
    ];
    phrases.sort((a, b) => (a['start'] as int).compareTo(b['start'] as int));

    int currentPos = 0;
    for (var phrase in phrases) {
      int start = phrase['start'] as int;
      String text = phrase['text'] as String;
      String title = phrase['title'] as String;
      bool isTerms = text == termsAr || text == termsAr2 || text == termsEn;

      // Add text before the link
      if (start > currentPos) {
        spans.add(TextSpan(text: fullText.substring(currentPos, start)));
      }

      // Add the clickable link
      spans.add(
        TextSpan(
          text: text,
          style: const TextStyle(
            color: Color(0xFF13EC5B),
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.underline,
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () {
              if (isTerms) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TermsScreen()),
                );
              } else {
                _showPlaceholderDialog(title);
              }
            },
        ),
      );
      currentPos = start + text.length;
    }

    // Add remaining text
    if (currentPos < fullText.length) {
      spans.add(TextSpan(text: fullText.substring(currentPos)));
    }

    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: const TextStyle(
          fontSize: 11,
          fontFamily: 'Inter',
          color: Color(0xFF94A3B8),
          height: 1.5,
        ),
        children: spans,
      ),
    );
  }

  Widget _buildImagePlaceholder(String assetPath) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        assetPath,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            const Icon(Icons.image, color: Colors.grey),
      ),
    );
  }
}
