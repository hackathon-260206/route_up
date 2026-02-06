import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import '../vo/signup_data.dart';
import 'join_base_scaffold.dart';
import 'join_page_route.dart';
import 'join_screen_6.dart';

class JoinScreen5 extends StatefulWidget {
  final SignupData data;
  const JoinScreen5({super.key, required this.data});

  @override
  State<JoinScreen5> createState() => _JoinScreen5State();
}

class _JoinScreen5State extends State<JoinScreen5> {
  final _yearCtrl = TextEditingController();
  final _monthCtrl = TextEditingController();
  final _dayCtrl = TextEditingController();
  final _monthFocus = FocusNode();
  final _dayFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _yearCtrl.addListener(_onChanged);
    _monthCtrl.addListener(_onChanged);
    _dayCtrl.addListener(_onChanged);
  }

  void _onChanged() => setState(() {});

  @override
  void dispose() {
    _yearCtrl.dispose();
    _monthCtrl.dispose();
    _dayCtrl.dispose();
    _monthFocus.dispose();
    _dayFocus.dispose();
    super.dispose();
  }

  bool get _isValid {
    final y = int.tryParse(_yearCtrl.text) ?? 0;
    final m = int.tryParse(_monthCtrl.text) ?? 0;
    final d = int.tryParse(_dayCtrl.text) ?? 0;
    return y >= 1900 && y <= 2025 && m >= 1 && m <= 12 && d >= 1 && d <= 31;
  }

  InputDecoration _fieldDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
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
    );
  }

  TextStyle get _inputStyle => const TextStyle(
    color: Color(0xFF0D0D0D),
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  @override
  Widget build(BuildContext context) {
    return JoinBaseScaffold(
      step: 5,
      title: '생년월일을 입력해주세요',
      subtitle: 'ex. 19950520',
      buttonEnabled: _isValid,
      bottomHint: '생년월일을 입력해야 다음 단계로 이동할 수 있어요.',
      onNext: () {
        widget.data.birthYear = _yearCtrl.text.trim();
        widget.data.birthMonth = _monthCtrl.text.trim().padLeft(2, '0');
        widget.data.birthDay = _dayCtrl.text.trim().padLeft(2, '0');
        Navigator.push(
            context, joinPageRoute(JoinScreen6(data: widget.data)));
      },
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Year
          _label('탄생한 해'),
          const SizedBox(height: 10),
          TextField(
            controller: _yearCtrl,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            maxLength: 4,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: _inputStyle,
            cursorColor: const Color(0xFF2E3192),
            decoration:
            _fieldDecoration('YYYY').copyWith(counterText: ''),
            onChanged: (v) {
              if (v.length == 4) _monthFocus.requestFocus();
            },
          ),

          const SizedBox(height: 16),

          // Month
          _label('탄생한 달'),
          const SizedBox(height: 10),
          TextField(
            controller: _monthCtrl,
            focusNode: _monthFocus,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            maxLength: 2,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: _inputStyle,
            cursorColor: const Color(0xFF2E3192),
            decoration:
            _fieldDecoration('MM').copyWith(counterText: ''),
            onChanged: (v) {
              if (v.length == 2) _dayFocus.requestFocus();
            },
          ),

          const SizedBox(height: 16),

          // Day
          _label('탄생한 날'),
          const SizedBox(height: 10),
          TextField(
            controller: _dayCtrl,
            focusNode: _dayFocus,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            maxLength: 2,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: _inputStyle,
            cursorColor: const Color(0xFF2E3192),
            decoration:
            _fieldDecoration('DD').copyWith(counterText: ''),
          ),
        ],
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF3A3A3A),
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}