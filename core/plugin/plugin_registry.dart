import 'app_plugin.dart';

class PluginRegistry {
  static final List<AppPlugin> _plugins = [];

  static void register(AppPlugin plugin) {
    _plugins.add(plugin);
  }

  static List<AppPlugin> get plugins => _plugins;
}