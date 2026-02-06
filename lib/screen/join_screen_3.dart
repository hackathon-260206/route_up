import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../vo/signup_data.dart';
import 'join_base_scaffold.dart';
import 'join_page_route.dart';
import 'join_screen_4.dart';

class JoinScreen3 extends StatefulWidget {
  final SignupData data;
  const JoinScreen3({super.key, required this.data});

  @override
  State<JoinScreen3> createState() => _JoinScreen3State();
}

class _JoinScreen3State extends State<JoinScreen3> {
  final _controller = TextEditingController();
  bool _obscure = true;
  int _strength = 0; // 0-4

  void _evaluate(String pw) {
    int s = 0;
    if (pw.length >= 8) s++;
    if (RegExp(r'[0-9]').hasMatch(pw)) s++;
    if (RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(pw)) s++;
    if (pw.length >= 12) s++;
    setState(() => _strength = s);
  }

  bool get _isValid => _strength >= 2 && _controller.text.length >= 8;

  String get _strengthLabel {
    if (_controller.text.isEmpty) return '';
    if (_strength <= 1) return '보안이 약합니다.';
    if (_strength == 2) return '보통 수준입니다.';
    return '안전한 비밀번호입니다.';
  }

  Color get _strengthColor {
    if (_strength <= 1) return const Color(0xFFFF3B30);
    if (_strength == 2) return const Color(0xFFFF9500);
    return const Color(0xFF34C759);
  }

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => _evaluate(_controller.text));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return JoinBaseScaffold(
      step: 3,
      title: '사용하실 비밀번호를\n설정해주세요',
      subtitle: '향후 계정 복구 및 중요한 알림 수신에 사용돼요.',
      buttonEnabled: _isValid,
      bottomHint: '보안 규칙에 맞을 때만 다음 단계로 이동할 수 있어요.',
      onNext: () {
        widget.data.password = _controller.text;
        Navigator.push(
            context, joinPageRoute(JoinScreen4(data: widget.data)));
      },
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Card wrapper
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F8FA),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFEEEEF0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Label row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '비밀번호',
                      style: TextStyle(
                        color: Color(0xFF3A3A3A),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '보안 강화',
                      style: TextStyle(
                        color: const Color(0xFF5B5FC7),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Password field
                TextField(
                  controller: _controller,
                  obscureText: _obscure,
                  style: const TextStyle(
                    color: Color(0xFF0D0D0D),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  cursorColor: const Color(0xFF2E3192),
                  decoration: InputDecoration(
                    hintText: '비밀번호를 입력해주세요',
                    hintStyle: const TextStyle(
                      color: Color(0xFFBDBDBD),
                      fontSize: 16,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                      const BorderSide(color: Color(0xFFE8E8EC)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                      const BorderSide(color: Color(0xFFE8E8EC)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                          color: Color(0xFF2E3192), width: 1.5),
                    ),
                    suffixIcon: GestureDetector(
                      onTap: () => setState(() => _obscure = !_obscure),
                      child: Icon(
                        _obscure
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: const Color(0xFFAAAAAA),
                        size: 22,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Rule hint
                Text(
                  '8자리 이상, 숫자/특수문자 포함',
                  style: TextStyle(
                    color: const Color(0xFF7A7A7A),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 10),

                // Strength bars
                Row(
                  children: List.generate(4, (i) {
                    return Expanded(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOut,
                        height: 4,
                        margin: EdgeInsets.only(right: i < 3 ? 6 : 0),
                        decoration: BoxDecoration(
                          color: i < _strength
                              ? _strengthColor
                              : const Color(0xFFDDDDDD),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 8),

                // Strength label
                AnimatedOpacity(
                  opacity: _controller.text.isNotEmpty ? 1 : 0,
                  duration: const Duration(milliseconds: 250),
                  child: Text(
                    _strengthLabel,
                    style: TextStyle(
                      color: _strengthColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Hint bullets
          _hintBullet('@ 포함, 공백 없는 형식의 이메일이어야 해요.'),
          const SizedBox(height: 6),
          _hintBullet('회사/학교 이메일도 사용 가능해요.'),
        ],
      ),
    );
  }

  Widget _hintBullet(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 7),
          width: 5,
          height: 5,
          decoration: const BoxDecoration(
            color: Color(0xFFBBBBBB),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Color(0xFF9A9A9A),
              fontSize: 13,
              fontWeight: FontWeight.w400,
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }
}