import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class MorphButton extends HookConsumerWidget {
  const MorphButton({
    super.key,
    required this.onTap,
    required this.text,
    this.enabled = true,
    this.height = 52,
  });

  final Future<void> Function() onTap;
  final String text;
  final bool enabled;
  final double height;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(false);
    final isSuccess = useState(false);

    return GestureDetector(
      onTap: (enabled && !isLoading.value)
          ? () async {
              isLoading.value = true;

              try {
                HapticFeedback.lightImpact();
                await onTap();

                if (!context.mounted) return;

                isSuccess.value = true;

                await Future.delayed(const Duration(milliseconds: 800));
              } finally {
                if (context.mounted) {
                  isLoading.value = false;
                  isSuccess.value = false;
                }
              }
            }
          : null,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth = constraints.maxWidth;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOutCubic,
            height: height,
            constraints: BoxConstraints(
              minWidth: isLoading.value ? height : maxWidth,
              maxWidth: isLoading.value ? height : maxWidth,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(height),
              gradient: enabled
                  ? const LinearGradient(
                      colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                    )
                  : LinearGradient(
                      colors: [
                        Colors.grey.shade400,
                        Colors.grey.shade300,
                      ],
                    ),
            ),
            alignment: Alignment.center,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, anim) =>
                  ScaleTransition(scale: anim, child: child),
              child: isLoading.value
                  ? _buildLoader()
                  : isSuccess.value
                      ? _buildSuccess()
                      : _buildText(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLoader() {
    return const SizedBox(
      key: ValueKey("loader"),
      height: 20,
      width: 20,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        color: Colors.white,
      ),
    );
  }

  Widget _buildSuccess() {
    return const Icon(
      Icons.check,
      key: ValueKey("success"),
      color: Colors.white,
    );
  }

  Widget _buildText() {
    return Text(
      text,
      key: const ValueKey("text"),
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
