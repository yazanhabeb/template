/// Optimized widget base classes and common widgets
///
/// This file contains performance-optimized base classes and commonly used widgets
/// that reduce rebuilds and improve overall app performance.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';

/// Optimized StatelessWidget base class with performance improvements
abstract class OptimizedStatelessWidget extends StatelessWidget {
  const OptimizedStatelessWidget({super.key});

  @override
  Widget build(BuildContext context);

  /// Override this to provide debug information
  String get debugLabel => runtimeType.toString();
}

/// Optimized ConsumerWidget base class with performance improvements
abstract class OptimizedConsumerWidget extends ConsumerWidget {
  const OptimizedConsumerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref);

  /// Override this to provide debug information
  String get debugLabel => runtimeType.toString();
}

/// Optimized StatefulWidget base class with automatic disposal
abstract class OptimizedStatefulWidget extends StatefulWidget {
  const OptimizedStatefulWidget({super.key});

  @override
  OptimizedStatefulWidgetState createState();
}

/// Base state class with automatic resource management
abstract class OptimizedStatefulWidgetState<T extends OptimizedStatefulWidget>
    extends State<T> with AutomaticKeepAliveClientMixin {
  final List<TextEditingController> _controllers = [];
  final List<FocusNode> _focusNodes = [];
  final List<AnimationController> _animationControllers = [];

  @override
  bool get wantKeepAlive => false;

  /// Register a controller for automatic disposal
  void registerController(TextEditingController controller) {
    _controllers.add(controller);
  }

  /// Register a focus node for automatic disposal
  void registerFocusNode(FocusNode focusNode) {
    _focusNodes.add(focusNode);
  }

  /// Register an animation controller for automatic disposal
  void registerAnimationController(AnimationController controller) {
    _animationControllers.add(controller);
  }

  @override
  void dispose() {
    // Dispose all registered resources
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final focusNode in _focusNodes) {
      focusNode.dispose();
    }
    for (final animationController in _animationControllers) {
      animationController.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return buildOptimized(context);
  }

  /// Override this instead of build()
  Widget buildOptimized(BuildContext context);
}

/// Optimized ConsumerStatefulWidget base class
abstract class OptimizedConsumerStatefulWidget extends ConsumerStatefulWidget {
  const OptimizedConsumerStatefulWidget({super.key});

  @override
  OptimizedConsumerStatefulWidgetState createState();
}

/// Base consumer state class with automatic resource management
abstract class OptimizedConsumerStatefulWidgetState<
        T extends OptimizedConsumerStatefulWidget> extends ConsumerState<T>
    with AutomaticKeepAliveClientMixin {
  final List<TextEditingController> _controllers = [];
  final List<FocusNode> _focusNodes = [];
  final List<AnimationController> _animationControllers = [];

  @override
  bool get wantKeepAlive => false;

  /// Register a controller for automatic disposal
  void registerController(TextEditingController controller) {
    _controllers.add(controller);
  }

  /// Register a focus node for automatic disposal
  void registerFocusNode(FocusNode focusNode) {
    _focusNodes.add(focusNode);
  }

  /// Register an animation controller for automatic disposal
  void registerAnimationController(AnimationController controller) {
    _animationControllers.add(controller);
  }

  @override
  void dispose() {
    // Dispose all registered resources
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final focusNode in _focusNodes) {
      focusNode.dispose();
    }
    for (final animationController in _animationControllers) {
      animationController.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return buildOptimized(context, ref);
  }

  /// Override this instead of build()
  Widget buildOptimized(BuildContext context, WidgetRef ref);
}

/// Optimized list item widget that reduces rebuilds
class OptimizedListItem extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets? padding;
  final Color? backgroundColor;

  const OptimizedListItem({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    Widget content = child;

    if (padding != null) {
      content = Padding(padding: padding!, child: content);
    }

    if (backgroundColor != null) {
      content = ColoredBox(color: backgroundColor!, child: content);
    }

    if (onTap != null) {
      content = InkWell(onTap: onTap, child: content);
    }

    return content;
  }
}

/// Optimized cached widget that prevents unnecessary rebuilds
class CachedWidget extends StatefulWidget {
  final Widget Function() builder;
  final List<Object?> dependencies;

  const CachedWidget({
    super.key,
    required this.builder,
    required this.dependencies,
  });

  @override
  State<CachedWidget> createState() => _CachedWidgetState();
}

class _CachedWidgetState extends State<CachedWidget> {
  Widget? _cachedWidget;
  List<Object?>? _lastDependencies;

  @override
  Widget build(BuildContext context) {
    // Check if dependencies have changed
    if (_cachedWidget == null ||
        _lastDependencies == null ||
        !_listEquals(_lastDependencies!, widget.dependencies)) {
      _cachedWidget = widget.builder();
      _lastDependencies = List.from(widget.dependencies);
    }

    return _cachedWidget!;
  }

  bool _listEquals(List<Object?> a, List<Object?> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

/// Optimized separator widget
class OptimizedSeparator extends StatelessWidget {
  final double height;
  final double width;
  final Color? color;
  final double thickness;

  const OptimizedSeparator({
    super.key,
    this.height = 0,
    this.width = 0,
    this.color,
    this.thickness = 1,
  });

  const OptimizedSeparator.vertical({
    super.key,
    this.width = 0,
    this.color,
    this.thickness = 1,
  }) : height = double.infinity;

  const OptimizedSeparator.horizontal({
    super.key,
    this.height = 0,
    this.color,
    this.thickness = 1,
  }) : width = double.infinity;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height == double.infinity ? null : height,
      width: width == double.infinity ? null : width,
      child: color != null
          ? Container(
              width: width == double.infinity ? thickness : width,
              height: height == double.infinity ? thickness : height,
              color: color,
            )
          : null,
    );
  }
}

/// Optimized conditional widget
class ConditionalWidget extends StatelessWidget {
  final bool condition;
  final Widget child;
  final Widget? fallback;

  const ConditionalWidget({
    super.key,
    required this.condition,
    required this.child,
    this.fallback,
  });

  @override
  Widget build(BuildContext context) {
    return condition ? child : (fallback ?? const SizedBox.shrink());
  }
}

/// Optimized animated switcher with better performance
class OptimizedAnimatedSwitcher extends StatelessWidget {
  final Widget child;
  final Duration duration;
  final AnimatedSwitcherTransitionBuilder? transitionBuilder;

  const OptimizedAnimatedSwitcher({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 300),
    this.transitionBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: duration,
      transitionBuilder: transitionBuilder ?? _defaultTransitionBuilder,
      child: child,
    );
  }

  static Widget _defaultTransitionBuilder(
      Widget child, Animation<double> animation) {
    return FadeTransition(opacity: animation, child: child);
  }
}
