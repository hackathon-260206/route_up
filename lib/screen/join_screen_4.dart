import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../vo/signup_data.dart';
import 'join_base_scaffold.dart';
import 'join_page_route.dart';
import 'join_screen_5.dart';

class JoinScreen4 extends StatefulWidget {
  final SignupData data;
  const JoinScreen4({super.key, required this.data});

  @override
  State<JoinScreen4> createState() => _JoinScreen4State();
}

class _JoinScreen4State extends State<JoinScreen4> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _isValid => _controller.text.trim().length >= 2;

  @override
  Widget build(BuildContext context) {
    return JoinBaseScaffold(
      step: 4,
      title: '사용자 이름을 입력해주세요',
      subtitle: '신뢰성있는 멘토링을 위해 실명으로 작성해주세요.',
      buttonEnabled: _isValid,
      bottomHint: '이름을 입력해야 다음 단계로 이동할 수 있어요.',
      onNext: () {
        widget.data.name = _controller.text.trim();
        Navigator.push(
            context, joinPageRoute(JoinScreen5(data: widget.data)));
      },
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '이름',
            style: TextStyle(
              color: Color(0xFF3A3A3A),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _controller,
            textInputAction: TextInputAction.done,
            textCapitalization: TextCapitalization.words,
            style: const TextStyle(
              color: Color(0xFF0D0D0D),
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
            cursorColor: const Color(0xFF2E3192),
            decoration: InputDecoration(
              hintText: '홍길동',
              hintStyle: const TextStyle(
                color: Color(0xFFBDBDBD),
                fontSize: 16,
              ),
              filled: true,
              fillColor: const Color(0xFFF8F8FA),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFE8E8EC)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFE8E8EC)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide:
                const BorderSide(color: Color(0xFF2E3192), width: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}