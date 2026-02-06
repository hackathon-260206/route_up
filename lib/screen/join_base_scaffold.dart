import 'package:flutter/material.dart';

/// Shared scaffold for all join (signup) screens.
/// Provides: progress bar, back button, title/subtitle header, bottom CTA.
class JoinBaseScaffold extends StatelessWidget {
  /// Current step 1–6
  final int step;

  /// Total steps
  final int totalSteps;

  /// Bold title lines (can contain \n)
  final String title;

  /// Grey subtitle below title
  final String subtitle;

  /// Main scrollable body content
  final Widget body;

  /// Bottom button label
  final String buttonLabel;

  /// Whether the button is enabled
  final bool buttonEnabled;

  /// Called when button is tapped (and enabled)
  final VoidCallback onNext;

  /// Small grey hint text above the button
  final String? bottomHint;

  const JoinBaseScaffold({
    super.key,
    required this.step,
    this.totalSteps = 6,
    required this.title,
    required this.subtitle,
    required this.body,
    this.buttonLabel = '다음',
    required this.buttonEnabled,
    required this.onNext,
    this.bottomHint,
  });

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final progress = step / totalSteps;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: Column(
        children: [
          // ── Progress bar ──
          SizedBox(height: MediaQuery.of(context).padding.top),
          _ProgressBar(progress: progress),

          // ── Scrollable content ──
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  // Back button
                  Padding(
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
                  const SizedBox(height: 16),
                  // Title + subtitle
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            color: Color(0xFF0D0D0D),
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            height: 1.35,
                            letterSpacing: -0.8,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            color: Color(0xFF8A8A8A),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            height: 1.55,
                            letterSpacing: -0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Page-specific body
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: body,
                  ),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),

          // ── Bottom CTA ──
          Container(
            color: Colors.white,
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              bottom: bottomPadding + 20,
              top: 8,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (bottomHint != null) ...[
                  Text(
                    bottomHint!,
                    style: const TextStyle(
                      color: Color(0xFFAAAAAA),
                      fontSize: 12.5,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -0.1,
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOut,
                    child: ElevatedButton(
                      onPressed: buttonEnabled ? onNext : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonEnabled
                            ? const Color(0xFF2E3192)
                            : const Color(0xFFE2E3E8),
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: const Color(0xFFE2E3E8),
                        disabledForegroundColor: const Color(0xFFAAAAAA),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            buttonLabel,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.3,
                            ),
                          ),
                          if (buttonLabel != '가입 완료') ...[
                            const SizedBox(width: 6),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 20,
                              color: buttonEnabled
                                  ? Colors.white
                                  : const Color(0xFFAAAAAA),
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
        ],
      ),
    );
  }
}

// ── Animated linear progress bar ──
class _ProgressBar extends StatelessWidget {
  final double progress;
  const _ProgressBar({required this.progress});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 4,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              Container(
                width: constraints.maxWidth,
                color: const Color(0xFFEEEEF0),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOut,
                width: constraints.maxWidth * progress,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF5B5FC7), Color(0xFF2E3192)],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}