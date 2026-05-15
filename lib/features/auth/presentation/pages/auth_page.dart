import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/services/preferences_service.dart';
import 'package:safe_allergy/features/legal/presentation/pages/terms_page.dart';
import 'package:safe_allergy/features/legal/presentation/pages/privacy_page.dart';
import 'package:safe_allergy/core/injection/injection_container.dart';
import '../blocs/auth_bloc.dart';
import '../blocs/auth_event.dart';
import '../blocs/auth_state.dart';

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
            Navigator.of(context).popUntil((route) => route.isFirst);
          } else if (state is AuthError) {
            _showError(context, _friendlyError(context, state.message));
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
                    _buildLogo(),
                    const SizedBox(height: 16),
                    _buildAppTitle(),
                    const SizedBox(height: 4),
                    _buildSubtitle(l10n),
                    const SizedBox(height: 40),
                    _buildHeader(l10n),
                    const SizedBox(height: 8),
                    _buildHeaderSubtitle(l10n),
                    const SizedBox(height: 32),
                    if (!_isLoginMode) _buildNameField(l10n, isLoading),
                    _buildEmailField(l10n, isLoading),
                    const SizedBox(height: 20),
                    _buildPasswordField(l10n, isLoading, context),
                    const SizedBox(height: 24),
                    _buildSubmitButton(l10n, isLoading, context),
                    const SizedBox(height: 12),
                    _buildTermsPrivacyText(l10n),
                    const SizedBox(height: 24),
                    _buildToggleMode(l10n, isLoading),
                    const SizedBox(height: 48),
                    _buildSecureInfo(l10n),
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

  Widget _buildLogo() {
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

  Widget _buildAppTitle() {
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

  Widget _buildSubtitle(AppLocalizations l10n) {
    return Text(
      l10n.eatWithConfidence,
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 16, color: Color(0xFF64748B)),
    );
  }

  Widget _buildHeader(AppLocalizations l10n) {
    return Text(
      _isLoginMode ? l10n.welcomeBack : l10n.createAccount,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Color(0xFF0F172A),
      ),
    );
  }

  Widget _buildHeaderSubtitle(AppLocalizations l10n) {
    return Padding(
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
    final fullText = l10n.termsPrivacyText;
    return Text(
      fullText,
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8), height: 1.5),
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
