import 'package:flutter/material.dart';
import '../http/api_service.dart';
import 'main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  // ── Controllers ──
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  // ── State ──
  bool _showPasswordField = false;
  bool _obscurePassword = true;
  bool _hasError = false;
  bool _isLoading = false;
  String _emailError = '';
  String _passwordError = '';

  // ── Animation ──
  late final AnimationController _headerAnimController;
  late final Animation<double> _headerFade;
  late final Animation<Offset> _headerSlide;

  late final AnimationController _formAnimController;
  late final Animation<double> _formFade;
  late final Animation<Offset> _formSlide;

  late final AnimationController _buttonAnimController;
  late final Animation<double> _buttonFade;

  @override
  void initState() {
    super.initState();

    // Header animation
    _headerAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _headerFade = CurvedAnimation(
      parent: _headerAnimController,
      curve: Curves.easeOut,
    );
    _headerSlide = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _headerAnimController,
      curve: Curves.easeOut,
    ));

    // Form animation
    _formAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _formFade = CurvedAnimation(
      parent: _formAnimController,
      curve: Curves.easeOut,
    );
    _formSlide = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _formAnimController,
      curve: Curves.easeOut,
    ));

    // Button animation
    _buttonAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _buttonFade = CurvedAnimation(
      parent: _buttonAnimController,
      curve: Curves.easeOut,
    );

    // Kick off staggered entrance
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _headerAnimController.forward();
    });
    Future.delayed(const Duration(milliseconds: 450), () {
      if (mounted) _formAnimController.forward();
    });
    Future.delayed(const Duration(milliseconds: 650), () {
      if (mounted) _buttonAnimController.forward();
    });

    // Listen for email input to reveal password field
    _emailController.addListener(_onEmailChanged);
    _passwordController.addListener(_onFieldChanged);
  }

  @override
  void dispose() {
    _headerAnimController.dispose();
    _formAnimController.dispose();
    _buttonAnimController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  // ── Validation helpers ──
  bool _isValidEmail(String email) {
    if (email.isEmpty) return false;
    final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w{2,}$');
    return regex.hasMatch(email);
  }

  bool get _isFormValid =>
      _emailController.text.trim().isNotEmpty &&
          _passwordController.text.trim().isNotEmpty;

  void _onEmailChanged() {
    final text = _emailController.text.trim();
    if (text.isNotEmpty && !_showPasswordField) {
      setState(() => _showPasswordField = true);
    }
    if (_hasError) {
      setState(() {
        _hasError = false;
        _emailError = '';
        _passwordError = '';
      });
    }
    setState(() {}); // rebuild button state
  }

  void _onFieldChanged() {
    if (_hasError) {
      setState(() {
        _hasError = false;
        _emailError = '';
        _passwordError = '';
      });
    }
    setState(() {}); // rebuild button state
  }

  Future<void> _handleLogin() async {
    // Clear previous errors
    setState(() {
      _hasError = false;
      _emailError = '';
      _passwordError = '';
    });

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    // Client-side validation
    if (!_isValidEmail(email)) {
      setState(() {
        _hasError = true;
        _emailError = '올바른 이메일 형식으로 입력해주세요.';
      });
      return;
    }

    if (password.length < 4) {
      setState(() {
        _hasError = true;
        _passwordError = '비밀번호를 4자 이상 입력해주세요.';
      });
      return;
    }

    // ── Call real login API ──
    setState(() => _isLoading = true);

    final result = await ApiService.login(
      email: email,
      password: password,
    );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (result.isSuccess) {
      final data = result.data!;
      final role = (data['role'] as String?)?.toLowerCase() ?? 'mentee';
      final name = (data['name'] as String?) ?? '사용자';

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => MainScreen(
            role: role,
            userName: name,
          ),
        ),
            (route) => false,
      );
    } else {
      setState(() {
        _hasError = true;
        _emailError = result.message ?? '아이디와 비밀번호를 다시 입력해주세요.';
        _passwordError = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: Column(
        children: [
          // ── Scrollable content ──
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                      height: MediaQuery.of(context).padding.top + 12),

                  // ── Back button ──
                  FadeTransition(
                    opacity: _headerFade,
                    child: SlideTransition(
                      position: _headerSlide,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 22,
                            color: Color(0xFF1A1A2E),
                          ),
                          splashRadius: 24,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── Header ──
                  FadeTransition(
                    opacity: _headerFade,
                    child: SlideTransition(
                      position: _headerSlide,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '로그인',
                              style: TextStyle(
                                color: Color(0xFF0D0D0D),
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.8,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              '로그인 해서 Route:Up의 서비스를 이용해보세요.',
                              style: TextStyle(
                                color: Color(0xFF8A8A8A),
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                                letterSpacing: -0.2,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // ── Form fields ──
                  FadeTransition(
                    opacity: _formFade,
                    child: SlideTransition(
                      position: _formSlide,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ═══ Email field ═══
                            _buildFieldLabel('아이디'),
                            const SizedBox(height: 8),
                            _buildEmailField(),
                            _buildErrorText(_emailError),

                            // ═══ Password field (progressive) ═══
                            AnimatedSize(
                              duration: const Duration(milliseconds: 350),
                              curve: Curves.easeOut,
                              alignment: Alignment.topCenter,
                              child: _showPasswordField
                                  ? AnimatedOpacity(
                                opacity:
                                _showPasswordField ? 1.0 : 0.0,
                                duration: const Duration(
                                    milliseconds: 400),
                                curve: Curves.easeOut,
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 24),
                                    _buildFieldLabel('비밀번호'),
                                    const SizedBox(height: 8),
                                    _buildPasswordField(),
                                    _buildErrorText(_passwordError),
                                  ],
                                ),
                              )
                                  : const SizedBox.shrink(),
                            ),

                            // ═══ Utility links ═══
                            if (_showPasswordField) ...[
                              const SizedBox(height: 24),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _buildTextLink('아이디 찾기'),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16),
                                    child: Container(
                                      width: 1,
                                      height: 14,
                                      color: const Color(0xFFD5D5D5),
                                    ),
                                  ),
                                  _buildTextLink('비밀번호 재설정'),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Bottom CTA ──
          FadeTransition(
            opacity: _buttonFade,
            child: Container(
              color: Colors.white,
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                bottom: bottomPadding + 20,
                top: 12,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: (_isFormValid && !_isLoading)
                      ? _handleLogin
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isFormValid
                        ? const Color(0xFF2E3192)
                        : const Color(0xFFD5D7E0),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: const Color(0xFFD5D7E0),
                    disabledForegroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                      : const Text(
                    '로그인',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.3,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════
  // Sub-widgets
  // ═══════════════════════════════════════════

  Widget _buildFieldLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF3A3A3A),
        fontSize: 14,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.2,
      ),
    );
  }

  Widget _buildEmailField() {
    return TextField(
      controller: _emailController,
      focusNode: _emailFocus,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      onSubmitted: (_) {
        if (!_showPasswordField) {
          setState(() => _showPasswordField = true);
        }
        _passwordFocus.requestFocus();
      },
      style: const TextStyle(
        color: Color(0xFF0D0D0D),
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      cursorColor: const Color(0xFF2E3192),
      decoration: InputDecoration(
        hintText: '아이디를 입력해주세요',
        hintStyle: const TextStyle(
          color: Color(0xFFBDBDBD),
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        border: UnderlineInputBorder(
          borderSide: BorderSide(
            color: _hasError && _emailError.isNotEmpty
                ? const Color(0xFFFF3B30)
                : const Color(0xFFE0E0E0),
          ),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: _hasError && _emailError.isNotEmpty
                ? const Color(0xFFFF3B30)
                : const Color(0xFFE0E0E0),
          ),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: _hasError && _emailError.isNotEmpty
                ? const Color(0xFFFF3B30)
                : const Color(0xFF2E3192),
            width: 1.5,
          ),
        ),
        contentPadding:
        const EdgeInsets.symmetric(vertical: 12, horizontal: 0),
        isDense: true,
      ),
    );
  }

  Widget _buildPasswordField() {
    return TextField(
      controller: _passwordController,
      focusNode: _passwordFocus,
      obscureText: _obscurePassword,
      textInputAction: TextInputAction.done,
      onSubmitted: (_) {
        if (_isFormValid) _handleLogin();
      },
      style: const TextStyle(
        color: Color(0xFF0D0D0D),
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      cursorColor: const Color(0xFF2E3192),
      decoration: InputDecoration(
        hintText: '비밀번호를 입력해주세요',
        hintStyle: const TextStyle(
          color: Color(0xFFBDBDBD),
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        border: UnderlineInputBorder(
          borderSide: BorderSide(
            color: _hasError && _passwordError.isNotEmpty
                ? const Color(0xFFFF3B30)
                : const Color(0xFFE0E0E0),
          ),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: _hasError && _passwordError.isNotEmpty
                ? const Color(0xFFFF3B30)
                : const Color(0xFFE0E0E0),
          ),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: _hasError && _passwordError.isNotEmpty
                ? const Color(0xFFFF3B30)
                : const Color(0xFF2E3192),
            width: 1.5,
          ),
        ),
        contentPadding:
        const EdgeInsets.symmetric(vertical: 12, horizontal: 0),
        isDense: true,
        suffixIcon: GestureDetector(
          onTap: () =>
              setState(() => _obscurePassword = !_obscurePassword),
          child: Icon(
            _obscurePassword
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: const Color(0xFFAAAAAA),
            size: 22,
          ),
        ),
        suffixIconConstraints: const BoxConstraints(
          minHeight: 22,
          minWidth: 22,
        ),
      ),
    );
  }

  Widget _buildErrorText(String text) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      alignment: Alignment.topLeft,
      child: text.isNotEmpty
          ? Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(
          text,
          style: const TextStyle(
            color: Color(0xFFFF3B30),
            fontSize: 13,
            fontWeight: FontWeight.w400,
            letterSpacing: -0.1,
          ),
        ),
      )
          : const SizedBox.shrink(),
    );
  }

  Widget _buildTextLink(String text) {
    return GestureDetector(
      onTap: () {
        // Navigate to respective screen
      },
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF5A5A5A),
          fontSize: 13,
          fontWeight: FontWeight.w400,
          decoration: TextDecoration.underline,
          decorationColor: Color(0xFF8A8A8A),
          letterSpacing: -0.1,
        ),
      ),
    );
  }
}