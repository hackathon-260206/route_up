import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../vo/signup_data.dart';
import 'join_base_scaffold.dart';
import 'join_page_route.dart';
import 'join_screen_3.dart';

class JoinScreen2 extends StatefulWidget {
  final SignupData data;
  const JoinScreen2({super.key, required this.data});

  @override
  State<JoinScreen2> createState() => _JoinScreen2State();
}

class _JoinScreen2State extends State<JoinScreen2> {
  final _controller = TextEditingController();
  bool _isValid = false;
  bool _touched = false;

  bool _validate(String v) {
    final regex = RegExp(r'^[\w\.\-]+@[\w\.\-]+\.\w{2,}$');
    return regex.hasMatch(v.trim());
  }

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final valid = _validate(_controller.text);
      if (valid != _isValid || !_touched) {
        setState(() {
          _isValid = valid;
          _touched = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return JoinBaseScaffold(
      step: 2,
      title: '로그인에 사용할\n이메일을 입력해주세요',
      subtitle: '향후 계정 복구 및 중요한 알림 수신에 사용돼요.',
      buttonEnabled: _isValid,
      bottomHint: '올바른 이메일 형식일 때만 다음 단계로 이동할 수 있어요.',
      onNext: () {
        widget.data.email = _controller.text.trim();
        Navigator.push(
            context, joinPageRoute(JoinScreen3(data: widget.data)));
      },
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label
          const Text(
            '이메일 주소',
            style: TextStyle(
              color: Color(0xFF3A3A3A),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),

          // Input
          TextField(
            controller: _controller,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            style: const TextStyle(
              color: Color(0xFF0D0D0D),
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
            cursorColor: const Color(0xFF2E3192),
            decoration: InputDecoration(
              hintText: 'example@email.com',
              hintStyle: const TextStyle(
                color: Color(0xFFBDBDBD),
                fontSize: 16,
              ),
              filled: true,
              fillColor: const Color(0xFFF8F8FA),
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 18),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: _touched && _isValid
                      ? const Color(0xFF34C759)
                      : const Color(0xFFE8E8EC),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: _touched && _isValid
                      ? const Color(0xFF34C759)
                      : const Color(0xFFE8E8EC),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: _isValid
                      ? const Color(0xFF34C759)
                      : const Color(0xFF2E3192),
                  width: 1.5,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Validation message
          AnimatedOpacity(
            opacity: _touched ? 1 : 0,
            duration: const Duration(milliseconds: 250),
            child: Row(
              children: [
                Icon(
                  _isValid
                      ? Icons.check_circle_rounded
                      : Icons.error_outline_rounded,
                  size: 16,
                  color: _isValid
                      ? const Color(0xFF34C759)
                      : const Color(0xFFFF3B30),
                ),
                const SizedBox(width: 6),
                Text(
                  _isValid ? '사용 가능한 이메일 입니다.' : '올바른 이메일 형식이 아닙니다.',
                  style: TextStyle(
                    color: _isValid
                        ? const Color(0xFF34C759)
                        : const Color(0xFFFF3B30),
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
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