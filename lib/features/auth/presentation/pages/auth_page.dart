import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/services/preferences_service.dart';
import 'package:safe_allergy/core/injection/injection_container.dart';
import 'package:safe_allergy/features/legal/presentation/pages/terms_page.dart';
import 'package:safe_allergy/features/legal/presentation/pages/privacy_page.dart';
import '../blocs/auth_bloc.dart';
import '../blocs/auth_event.dart';
import '../blocs/auth_state.dart';
import 'package:safe_allergy/core/presentation/widgets/fade_in_slide.dart';
import 'package:safe_allergy/features/home/presentation/pages/home_page.dart';
import 'package:safe_allergy/features/allergy/presentation/pages/allergy_selection_page.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool _obscurePassword = true;
  bool _isLoginMode = true;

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

  void _toggleMode() {
    setState(() {
      _isLoginMode = !_isLoginMode;
      _nameController.clear();
      _emailController.clear();
      _passwordController.clear();
    });
  }

  void _handleSubmit(BuildContext context) {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final name = _nameController.text.trim();
    final l10n = AppLocalizations.of(context)!;

    if (email.isEmpty || password.isEmpty) {
      _showError(context, l10n.enterEmailPassError);
      return;
    }

    if (!_isLoginMode && name.isEmpty) {
      _showError(context, l10n.enterFullNameError);
      return;
    }

    if (_isLoginMode) {
      context.read<AuthBloc>().add(LoginRequestedEvent(email: email, password: password));
    } else {
      context.read<AuthBloc>().add(SignupRequestedEvent(email: email, password: password, name: name));
    }
  }

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  String _friendlyError(BuildContext context, String code) {
    final l10n = AppLocalizations.of(context)!;
    switch (code) {
      case 'email-already-in-use':
        return l10n.emailInUseError;
      case 'weak-password':
        return l10n.weakPasswordError;
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return l10n.incorrectEmailPassError;
      case 'user-disabled':
        return l10n.accountDisabledError;
      case 'too-many-requests':
        return l10n.tooManyRequestsError;
      case 'invalid-email':
        return l10n.invalidEmailError;
      case 'network-request-failed':
        return 'يرجى التحقق من اتصال الإنترنت';
      default:
        return '${l10n.somethingWentWrong} ($code)';
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => sl<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            PreferencesService.hasSeenOnboarding = true;
            if (context.mounted) {
              final hasCompleted = PreferencesService.hasCompletedSetup;
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (ctx) => hasCompleted ? const HomePage() : const AllergySelectionPage(),
                ),
                (route) => false,
              );
            }
          } else if (state is AuthError) {
            if (context.mounted) {
              _showError(context, _friendlyError(context, state.message));
            }
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return Scaffold(
            backgroundColor: const Color(0xFFF8F9FA),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 16),
                    const FadeInSlide(
                      delay: Duration(milliseconds: 200),
                      child: _LogoWidget(),
                    ),
                    const SizedBox(height: 16),
                    const FadeInSlide(
                      delay: Duration(milliseconds: 300),
                      child: _AppTitleWidget(),
                    ),
                    const SizedBox(height: 4),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 400),
                      child: _SubtitleWidget(l10n: l10n),
                    ),
                    const SizedBox(height: 40),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 500),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: _HeaderWidget(isLoginMode: _isLoginMode, l10n: l10n, key: ValueKey(_isLoginMode)),
                      ),
                    ),
                    const SizedBox(height: 8),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 600),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: _HeaderSubtitleWidget(isLoginMode: _isLoginMode, l10n: l10n, key: ValueKey(_isLoginMode)),
                      ),
                    ),
                    const SizedBox(height: 32),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 700),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 400),
                        transitionBuilder: (Widget child, Animation<double> animation) {
                          return FadeTransition(opacity: animation, child: SizeTransition(sizeFactor: animation, child: child));
                        },
                        child: !_isLoginMode ? _buildNameField(l10n, isLoading) : const SizedBox.shrink(),
                      ),
                    ),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 800),
                      child: _buildEmailField(l10n, isLoading),
                    ),
                    const SizedBox(height: 20),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 900),
                      child: _buildPasswordField(l10n, isLoading, context),
                    ),
                    const SizedBox(height: 24),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 1000),
                      child: _buildSubmitButton(l10n, isLoading, context),
                    ),
                    const SizedBox(height: 12),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 1100),
                      child: _buildTermsPrivacyText(l10n),
                    ),
                    const SizedBox(height: 24),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 1200),
                      child: _buildToggleMode(l10n, isLoading),
                    ),
                    const SizedBox(height: 48),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 1300),
                      child: _buildSecureInfo(l10n),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNameField(AppLocalizations l10n, bool isLoading) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.fullName,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF334155)),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _nameController,
          enabled: !isLoading,
          decoration: _inputDecoration(l10n.fullNameHint, Icons.person_outline),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildEmailField(AppLocalizations l10n, bool isLoading) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.emailAddress,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF334155)),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _emailController,
          enabled: !isLoading,
          keyboardType: TextInputType.emailAddress,
          decoration: _inputDecoration(l10n.emailPlaceholder, Icons.email_outlined),
        ),
      ],
    );
  }

  Widget _buildPasswordField(AppLocalizations l10n, bool isLoading, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.password,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF334155)),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _passwordController,
          enabled: !isLoading,
          obscureText: _obscurePassword,
          onSubmitted: (_) => _handleSubmit(context),
          decoration: _inputDecoration('••••••••', Icons.lock_outline).copyWith(
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                color: const Color(0xFF94A3B8),
              ),
              onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
            ),
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
      prefixIcon: Icon(icon, color: const Color(0xFF94A3B8)),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 16),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF13EC5B), width: 2),
      ),
    );
  }

  Widget _buildSubmitButton(AppLocalizations l10n, bool isLoading, BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : () => _handleSubmit(context),
      style: ElevatedButton.styleFrom(
        backgroundColor: _isLoginMode ? Colors.white : const Color(0xFF13EC5B),
        foregroundColor: const Color(0xFF13EC5B),
        side: _isLoginMode ? const BorderSide(color: Color(0xFF13EC5B), width: 2) : BorderSide.none,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
      ),
      child: isLoading
          ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2.5))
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
                Icon(Icons.arrow_forward, color: _isLoginMode ? const Color(0xFF13EC5B) : const Color(0xFF0F172A), size: 18),
              ],
            ),
    );
  }

  Widget _buildTermsPrivacyText(AppLocalizations l10n) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8), height: 1.5),
        children: [
          const TextSpan(text: 'بالتسجيل، فإنك توافق على '),
          TextSpan(
            text: 'شروط الاستخدام',
            style: const TextStyle(
              color: Color(0xFF13EC5B),
              fontWeight: FontWeight.bold,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const TermsPage(),
                    ),
                  ),
          ),
          const TextSpan(text: ' و'),
          TextSpan(
            text: 'سياسة الخصوصية',
            style: const TextStyle(
              color: Color(0xFF13EC5B),
              fontWeight: FontWeight.bold,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PrivacyPage(),
                    ),
                  ),
          ),
          const TextSpan(text: ' الخاصة بنا'),
        ],
      ),
    );
  }

  Widget _buildToggleMode(AppLocalizations l10n, bool isLoading) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          _isLoginMode ? '${l10n.dontHaveAccount} ' : '${l10n.alreadyHaveAccount} ',
          style: const TextStyle(color: Color(0xFF64748B), fontSize: 14),
        ),
        GestureDetector(
          onTap: isLoading ? null : _toggleMode,
          child: Text(
            _isLoginMode ? l10n.signUp : l10n.logInText,
            style: const TextStyle(color: Color(0xFF13EC5B), fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ),
      ],
    );
  }

  Widget _buildSecureInfo(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0FDF4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFDCFCE7)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.verified_user, color: Color(0xFF13EC5B), size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.securePrivate, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
                const SizedBox(height: 4),
                Text(l10n.securePrivateDesc, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B), height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LogoWidget extends StatelessWidget {
  const _LogoWidget();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: ClipOval(
        child: Image.asset(
          'assets/images/app_icon.png',
          width: 72,
          height: 72,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class _AppTitleWidget extends StatelessWidget {
  const _AppTitleWidget();
  @override
  Widget build(BuildContext context) {
    return const Text(
      'حساسية آمنة',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w900,
        color: Color(0xFF0F172A),
      ),
    );
  }
}

class _SubtitleWidget extends StatelessWidget {
  final AppLocalizations l10n;
  const _SubtitleWidget({required this.l10n});
  @override
  Widget build(BuildContext context) {
    return Text(
      l10n.eatWithConfidence,
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 16, color: Color(0xFF64748B)),
    );
  }
}

class _HeaderWidget extends StatelessWidget {
  final bool isLoginMode;
  final AppLocalizations l10n;
  const _HeaderWidget({super.key, required this.isLoginMode, required this.l10n});
  @override
  Widget build(BuildContext context) {
    return Text(
      isLoginMode ? l10n.welcomeBack : l10n.createAccount,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Color(0xFF0F172A),
      ),
    );
  }
}

class _HeaderSubtitleWidget extends StatelessWidget {
  final bool isLoginMode;
  final AppLocalizations l10n;
  const _HeaderSubtitleWidget({super.key, required this.isLoginMode, required this.l10n});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Text(
        isLoginMode ? l10n.signInSubtitle : l10n.joinCommunity,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 14,
          color: Color(0xFF64748B),
          height: 1.4,
        ),
      ),
    );
  }
}
