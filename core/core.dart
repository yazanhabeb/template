/// Core module exports
///
/// This file provides a clean API for importing all core functionality.
/// Import this file to get access to all core components.
///
/// Example:
/// ```dart
/// import 'package:app_name/core/core.dart';
///
/// // Now you can use all core components
/// AppConfig.appName
/// AppInitializationService.initializeApp()
/// OptimizedConsumerWidget, PerformanceUtils, etc.
/// ```

// Configuration
export 'config/app_config.dart';

// Services
export 'services/app_initialization_service.dart';

// Providers
export 'providers/app_providers.dart';
export 'providers/optimized_providers.dart';

// Mixins
export 'mixins/keyboard_mixin.dart';

// Widgets
export 'widgets/app_builder.dart';
export 'widgets/my_app.dart';
export 'widgets/optimized_widgets.dart';

// Observers
export 'observers/app_provider_observer.dart';

// Network
export 'network/optimized_dio_client.dart';

// Repositories
export 'repositories/base_repository.dart';

// Utils
export 'utils/performance_utils.dart';
export 'utils/funtions.dart';

// Extensions
export 'extensions/extensions.dart';

// Debug (only in development)
export 'debug/debug_helper.dart';
export 'debug/performance_dashboard.dart';
