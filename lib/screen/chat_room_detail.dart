import 'package:flutter/material.dart';

// ═══════════════════════════════════════
// Chat Message Model
// ═══════════════════════════════════════
enum MessageType { date, incoming, outgoing }

class ChatMessage {
  final MessageType type;
  final String text;
  final String time; // e.g. '오전 10:32'
  final String? dateLabel; // e.g. '2024년 10월 12일'

  const ChatMessage({
    required this.type,
    this.text = '',
    this.time = '',
    this.dateLabel,
  });
}

// ═══════════════════════════════════════
// Dummy conversation
// ═══════════════════════════════════════
final List<ChatMessage> _dummyMessages = [
  const ChatMessage(type: MessageType.date, dateLabel: '2024년 10월 12일'),
  const ChatMessage(
      type: MessageType.incoming,
      text: '안녕하세요! 오늘 3시 미팅 괜찮으세요?',
      time: '오전 10:32'),
  const ChatMessage(
      type: MessageType.outgoing,
      text: '네, 3시에 Zoom으로 진행하죠!',
      time: '오전 10:34'),
  const ChatMessage(
      type: MessageType.incoming,
      text: '어젠다 간단히 정리해서 보내주실 수 있을까요?',
      time: '오전 10:35'),
  const ChatMessage(
      type: MessageType.outgoing,
      text: '네, 잠시만요. 주요 논의 내용 3가지로 정리해볼게요.',
      time: '오전 10:36'),
  const ChatMessage(type: MessageType.date, dateLabel: '2024년 10월 13일'),
  const ChatMessage(
      type: MessageType.incoming,
      text: '어제 미팅 너무 좋았어요. 정리본 공유해주셔서 감사합니다 😊',
      time: '오전 9:12'),
  const ChatMessage(
      type: MessageType.outgoing,
      text: '저야말로요! 다음 주 일정도 캘린더에 공유드릴게요 🙌',
      time: '오전 9:15'),
];

// ═══════════════════════════════════════
// Chat Room Detail Screen
// ═══════════════════════════════════════
class ChatRoomDetail extends StatefulWidget {
  final String peerName;
  final bool isOnline;

  const ChatRoomDetail({
    super.key,
    required this.peerName,
    this.isOnline = true,
  });

  @override
  State<ChatRoomDetail> createState() => _ChatRoomDetailState();
}

class _ChatRoomDetailState extends State<ChatRoomDetail> {
  final _inputCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  late List<ChatMessage> _messages;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _messages = List.from(_dummyMessages);
    _inputCtrl.addListener(() {
      final has = _inputCtrl.text.trim().isNotEmpty;
      if (has != _hasText) setState(() => _hasText = has);
    });
  }

  @override
  void dispose() {
    _inputCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _inputCtrl.text.trim();
    if (text.isEmpty) return;

    final now = TimeOfDay.now();
    final ampm = now.hour < 12 ? '오전' : '오후';
    final h = now.hourOfPeriod == 0 ? 12 : now.hourOfPeriod;
    final m = now.minute.toString().padLeft(2, '0');

    setState(() {
      _messages.add(ChatMessage(
        type: MessageType.outgoing,
        text: text,
        time: '$ampm $h:$m',
      ));
    });

    _inputCtrl.clear();

    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent + 80,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: Column(
        children: [
          // ── App Bar ──
          _buildAppBar(context),

          // ── Divider ──
          Container(height: 0.5, color: const Color(0xFFEEEEF0)),

          // ── Messages ──
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: _messages.length,
              itemBuilder: (_, i) => _buildItem(_messages[i]),
            ),
          ),

          // ── Input bar ──
          _buildInputBar(bottomPad),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════
  // App Bar
  // ═══════════════════════════════════════
  Widget _buildAppBar(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8,
        left: 8,
        right: 16,
        bottom: 12,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFE8E8EC)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded,
                  size: 16, color: Color(0xFF1A1A2E)),
            ),
          ),
          const SizedBox(width: 4),

          // 3D-style avatar
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFE8D5F5), Color(0xFFF5E0EC)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFE8D5F5).withOpacity(0.5),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Icon(Icons.person_rounded,
                color: Color(0xFF9B59B6), size: 24),
          ),
          const SizedBox(width: 12),

          // Name + status
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(widget.peerName,
                  style: const TextStyle(
                      color: Color(0xFF0D0D0D),
                      fontSize: 16,
                      fontWeight: FontWeight.w700)),
              if (widget.isOnline)
                const Text('온라인',
                    style: TextStyle(
                        color: Color(0xFF34C759),
                        fontSize: 12,
                        fontWeight: FontWeight.w500)),
            ],
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════
  // Message item dispatcher
  // ═══════════════════════════════════════
  Widget _buildItem(ChatMessage msg) {
    switch (msg.type) {
      case MessageType.date:
        return _DateDivider(label: msg.dateLabel ?? '');
      case MessageType.incoming:
        return _IncomingBubble(msg: msg);
      case MessageType.outgoing:
        return _OutgoingBubble(msg: msg);
    }
  }

  // ═══════════════════════════════════════
  // Input bar
  // ═══════════════════════════════════════
  Widget _buildInputBar(double bottomPad) {
    return Container(
      padding: EdgeInsets.only(
        left: 12,
        right: 12,
        top: 10,
        bottom: bottomPad + 10,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFF0F0F0))),
      ),
      child: Row(
        children: [
          // + button
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFF2F4F6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.add_rounded,
                  color: Color(0xFF8A8A8A), size: 22),
            ),
          ),
          const SizedBox(width: 10),

          // Text field
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF2F4F6),
                borderRadius: BorderRadius.circular(22),
              ),
              child: TextField(
                controller: _inputCtrl,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _sendMessage(),
                style: const TextStyle(
                    color: Color(0xFF0D0D0D), fontSize: 15),
                cursorColor: const Color(0xFF2E3192),
                decoration: const InputDecoration(
                  hintText: '메시지를 입력하세요',
                  hintStyle: TextStyle(
                      color: Color(0xFFBDBDBD), fontSize: 15),
                  border: InputBorder.none,
                  contentPadding:
                  EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),

          // Send button
          GestureDetector(
            onTap: _hasText ? _sendMessage : null,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: _hasText
                    ? const Color(0xFF5B5FC7)
                    : const Color(0xFFE2E3E8),
                borderRadius: BorderRadius.circular(14),
                boxShadow: _hasText
                    ? [
                  BoxShadow(
                    color: const Color(0xFF5B5FC7).withOpacity(0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
                    : [],
              ),
              child: Icon(
                Icons.send_rounded,
                color: _hasText ? Colors.white : const Color(0xFFAAAAAA),
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════
// Date Divider
// ═══════════════════════════════════════
class _DateDivider extends StatelessWidget {
  final String label;
  const _DateDivider({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: Row(
        children: [
          const Expanded(child: Divider(color: Color(0xFFE8E8EC), height: 1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F7FB),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE8E8EC)),
              ),
              child: Text(label,
                  style: const TextStyle(
                      color: Color(0xFF8A8A8A),
                      fontSize: 12,
                      fontWeight: FontWeight.w500)),
            ),
          ),
          const Expanded(child: Divider(color: Color(0xFFE8E8EC), height: 1)),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════
// Incoming Bubble (peer — left)
// ═══════════════════════════════════════
class _IncomingBubble extends StatelessWidget {
  final ChatMessage msg;
  const _IncomingBubble({required this.msg});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Avatar
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFE8D5F5), Color(0xFFF5E0EC)],
              ),
            ),
            child: const Icon(Icons.person_rounded,
                color: Color(0xFF9B59B6), size: 20),
          ),
          const SizedBox(width: 10),

          // Bubble
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                color: Color(0xFFF2F4F6),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                  bottomLeft: Radius.circular(6),
                ),
              ),
              child: Text(msg.text,
                  style: const TextStyle(
                      color: Color(0xFF1A1A2E),
                      fontSize: 15,
                      height: 1.45)),
            ),
          ),
          const SizedBox(width: 6),

          // Time
          Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Text(msg.time,
                style: const TextStyle(
                    color: Color(0xFFAAAAAA), fontSize: 11)),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════
// Outgoing Bubble (me — right)
// ═══════════════════════════════════════
class _OutgoingBubble extends StatelessWidget {
  final ChatMessage msg;
  const _OutgoingBubble({required this.msg});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Time
          Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Text(msg.time,
                style: const TextStyle(
                    color: Color(0xFFAAAAAA), fontSize: 11)),
          ),
          const SizedBox(width: 6),

          // Bubble
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF3A3FD8), Color(0xFF2E3192)],
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(6),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF2E3192).withOpacity(0.18),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Text(msg.text,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      height: 1.45)),
            ),
          ),
        ],
      ),
    );
  }
}