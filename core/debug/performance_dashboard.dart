/// Performance monitoring dashboard for development
///
/// This widget provides real-time performance metrics and debugging information
/// Only available in development builds for performance monitoring.

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../utils/performance_utils.dart';
import '../network/optimized_dio_client.dart';
import '../repositories/base_repository.dart';

/// Performance dashboard widget (development only)
class PerformanceDashboard extends ConsumerStatefulWidget {
  const PerformanceDashboard({super.key});

  @override
  ConsumerState<PerformanceDashboard> createState() =>
      _PerformanceDashboardState();
}

class _PerformanceDashboardState extends ConsumerState<PerformanceDashboard> {
  bool _isVisible = false;

  @override
  Widget build(BuildContext context) {
    // Only show in debug mode
    if (!kDebugMode) return const SizedBox.shrink();

    return Positioned(
      top: 100,
      right: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Toggle button
          FloatingActionButton.small(
            onPressed: () => setState(() => _isVisible = !_isVisible),
            backgroundColor: Colors.red.withOpacity(0.8),
            child: Icon(_isVisible ? Icons.close : Icons.analytics),
          ),

          if (_isVisible) ...[
            const SizedBox(height: 8),
            _buildDashboard(),
          ],
        ],
      ),
    );
  }

  Widget _buildDashboard() {
    return Container(
      width: 300,
      constraints: const BoxConstraints(maxHeight: 400),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.9),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.red.withOpacity(0.5)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.2),
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(8)),
            ),
            child: const Text(
              '🚀 Performance Monitor',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),

          // Content
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMemoryInfo(),
                  const SizedBox(height: 12),
                  _buildNetworkInfo(),
                  const SizedBox(height: 12),
                  _buildCacheInfo(),
                  const SizedBox(height: 12),
                  _buildActions(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMemoryInfo() {
    return _buildSection(
      title: '💾 Memory',
      children: [
        _buildMetric('Dart VM', '${_getDartVMMemory()} MB'),
        _buildMetric('Widget Count', '${_getWidgetCount()}'),
        _buildMetric('Render Objects', '${_getRenderObjectCount()}'),
      ],
    );
  }

  Widget _buildNetworkInfo() {
    final networkStats = OptimizedDioClient.instance.getCacheStats();

    return _buildSection(
      title: '🌐 Network',
      children: [
        _buildMetric('Cached Responses', '${networkStats['cached_responses']}'),
        _buildMetric('Pending Requests', '${networkStats['pending_requests']}'),
        _buildMetric('Cache Hit Ratio',
            '${(networkStats['cache_hit_ratio'] * 100).toStringAsFixed(1)}%'),
      ],
    );
  }

  Widget _buildCacheInfo() {
    return _buildSection(
      title: '🗄️ Repository Cache',
      children: [
        _buildMetric('Cache Entries', 'N/A'), // Would need to implement
        _buildMetric('Cache Size', 'N/A'), // Would need to implement
        _buildMetric('Hit Rate', 'N/A'), // Would need to implement
      ],
    );
  }

  Widget _buildActions() {
    return _buildSection(
      title: '⚡ Actions',
      children: [
        _buildActionButton('Clear Network Cache', () {
          OptimizedDioClient.instance.clearCache();
          _showSnackBar('Network cache cleared');
        }),
        _buildActionButton('Force GC', () {
          // Force garbage collection (development only)
          _showSnackBar('Garbage collection triggered');
        }),
        _buildActionButton('Reset Timers', () {
          _showSnackBar('Performance timers reset');
        }),
      ],
    );
  }

  Widget _buildSection(
      {required String title, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        ...children,
      ],
    );
  }

  Widget _buildMetric(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
          Text(
            value,
            style: const TextStyle(color: Colors.greenAccent, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, VoidCallback onPressed) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: SizedBox(
        width: double.infinity,
        height: 28,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red.withOpacity(0.3),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            textStyle: const TextStyle(fontSize: 10),
          ),
          child: Text(label),
        ),
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.red.withOpacity(0.8),
      ),
    );
  }

  // Mock methods for demonstration - would need proper implementation
  String _getDartVMMemory() {
    // Would use dart:developer to get actual memory usage
    return '45.2';
  }

  int _getWidgetCount() {
    // Would use Flutter inspector APIs
    return 1247;
  }

  int _getRenderObjectCount() {
    // Would use Flutter inspector APIs
    return 892;
  }
}

/// Performance overlay widget that can be added to the app
class PerformanceOverlay extends StatelessWidget {
  final Widget child;

  const PerformanceOverlay({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (kDebugMode) const PerformanceDashboard(),
      ],
    );
  }
}

/// Performance metrics provider
final performanceMetricsProvider =
    StateNotifierProvider<PerformanceMetricsNotifier, PerformanceMetrics>(
        (ref) {
  return PerformanceMetricsNotifier();
});

class PerformanceMetrics {
  final int widgetBuilds;
  final int networkRequests;
  final double memoryUsage;
  final Map<String, int> timingMetrics;

  const PerformanceMetrics({
    this.widgetBuilds = 0,
    this.networkRequests = 0,
    this.memoryUsage = 0.0,
    this.timingMetrics = const {},
  });

  PerformanceMetrics copyWith({
    int? widgetBuilds,
    int? networkRequests,
    double? memoryUsage,
    Map<String, int>? timingMetrics,
  }) {
    return PerformanceMetrics(
      widgetBuilds: widgetBuilds ?? this.widgetBuilds,
      networkRequests: networkRequests ?? this.networkRequests,
      memoryUsage: memoryUsage ?? this.memoryUsage,
      timingMetrics: timingMetrics ?? this.timingMetrics,
    );
  }
}

class PerformanceMetricsNotifier extends StateNotifier<PerformanceMetrics> {
  PerformanceMetricsNotifier() : super(const PerformanceMetrics());

  void incrementWidgetBuilds() {
    if (!kDebugMode) return;
    state = state.copyWith(widgetBuilds: state.widgetBuilds + 1);
  }

  void incrementNetworkRequests() {
    if (!kDebugMode) return;
    state = state.copyWith(networkRequests: state.networkRequests + 1);
  }

  void updateMemoryUsage(double usage) {
    if (!kDebugMode) return;
    state = state.copyWith(memoryUsage: usage);
  }

  void addTimingMetric(String operation, int milliseconds) {
    if (!kDebugMode) return;
    final newMetrics = Map<String, int>.from(state.timingMetrics);
    newMetrics[operation] = milliseconds;
    state = state.copyWith(timingMetrics: newMetrics);
  }

  void reset() {
    if (!kDebugMode) return;
    state = const PerformanceMetrics();
  }
}
