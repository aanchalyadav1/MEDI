import 'package:flutter/material.dart';
import 'package:medipulse_ai/core/design_system/theme/app_colors.dart';
import 'package:medipulse_ai/core/design_system/theme/app_spacing.dart';
import 'package:medipulse_ai/core/design_system/theme/app_text_styles.dart';
import 'package:medipulse_ai/core/design_system/widgets/app_card.dart';
import 'package:medipulse_ai/core/design_system/widgets/app_input_field.dart';

class ChatbotPage extends StatefulWidget {
  const ChatbotPage({super.key});

  @override
  State<ChatbotPage> createState() => _ChatbotPageState();
}

class _ChatbotPageState extends State<ChatbotPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [
    ChatMessage(
      isUser: false,
      text: 'Hello! I\'m your AI Health Companion. How can I help you today?',
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(
        isUser: true,
        text: _messageController.text,
        timestamp: DateTime.now(),
      ));
    });

    _messageController.clear();

    // Simulate AI response
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _messages.add(ChatMessage(
            isUser: false,
            text: 'I understand. Let me help you with that.',
            timestamp: DateTime.now(),
          ));
        });
        _scrollToBottom();
      }
    });

    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('AI Health Companion'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.mic),
            onPressed: () {
              // TODO: Open voice input
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Quick prompts
          Container(
            height: 80,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.paddingLG,
            ),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildQuickPrompt('How\'s my health?'),
                _buildQuickPrompt('Medicine reminders'),
                _buildQuickPrompt('Exercise tips'),
                _buildQuickPrompt('Diet advice'),
              ],
            ),
          ),
          // Messages
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(AppSpacing.paddingLG),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return _buildMessageBubble(message);
              },
            ),
          ),
          // Input field
          Container(
            padding: const EdgeInsets.all(AppSpacing.paddingLG),
            decoration: BoxDecoration(
              color: AppColors.surface,
              border: Border(
                top: BorderSide(
                  color: AppColors.surfaceLight,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: AppInputField(
                    hint: 'Type your message...',
                    controller: _messageController,
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: AppSpacing.gapMD),
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickPrompt(String text) {
    return Container(
      margin: const EdgeInsets.only(right: AppSpacing.marginSM),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.paddingMD,
        vertical: AppSpacing.paddingSM,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXL),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Center(
        child: Text(
          text,
          style: AppTextStyles.labelMedium.copyWith(
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.paddingMD),
      child: Row(
        mainAxisAlignment:
            message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!message.isUser) ...[
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.smart_toy,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: AppSpacing.gapSM),
          ],
          Flexible(
            child: AppCard(
              padding: const EdgeInsets.all(AppSpacing.paddingMD),
              backgroundColor: message.isUser
                  ? AppColors.primary
                  : AppColors.card,
              borderRadius: message.isUser
                  ? const BorderRadius.only(
                      topLeft: Radius.circular(AppSpacing.radiusLG),
                      topRight: Radius.circular(AppSpacing.radiusLG),
                      bottomLeft: Radius.circular(AppSpacing.radiusLG),
                      bottomRight: Radius.circular(AppSpacing.radiusSM),
                    )
                  : const BorderRadius.only(
                      topLeft: Radius.circular(AppSpacing.radiusSM),
                      topRight: Radius.circular(AppSpacing.radiusLG),
                      bottomLeft: Radius.circular(AppSpacing.radiusLG),
                      bottomRight: Radius.circular(AppSpacing.radiusLG),
                    ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: message.isUser ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gapXS),
                  Text(
                    _formatTime(message.timestamp),
                    style: AppTextStyles.labelSmall.copyWith(
                      color: message.isUser
                          ? Colors.white.withOpacity(0.7)
                          : AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (message.isUser) ...[
            const SizedBox(width: AppSpacing.gapSM),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person,
                color: AppColors.textTertiary,
                size: 20,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}

class ChatMessage {

  ChatMessage({
    required this.isUser,
    required this.text,
    required this.timestamp,
  });
  final bool isUser;
  final String text;
  final DateTime timestamp;
}
