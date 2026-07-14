import 'package:flutter/widgets.dart';

/// A tiny, dependency-free stand-in for the `provider` package.
///
/// It wraps a [ChangeNotifier] inside an [InheritedNotifier] so any widget
/// below it in the tree can read it, and will automatically rebuild whenever
/// [ChangeNotifier.notifyListeners] fires - all without adding a pub
/// dependency to the project.
///
/// Usage:
/// ```dart
/// ChangeNotifierProvider<AuthProvider>(
///   notifier: authProvider,
///   child: const MyApp(),
/// )
///
/// final auth = ChangeNotifierProvider.of<AuthProvider>(context);
/// ```
class ChangeNotifierProvider<T extends ChangeNotifier> extends InheritedNotifier<T> {
  const ChangeNotifierProvider({
    super.key,
    required T notifier,
    required super.child,
  }) : super(notifier: notifier);

  /// Reads the nearest [T] notifier above [context] in the widget tree.
  ///
  /// When [listen] is `true` (the default) the calling widget rebuilds
  /// automatically whenever the notifier calls `notifyListeners()`. Pass
  /// `listen: false` inside callbacks (e.g. `onPressed`) where a rebuild
  /// isn't needed or desired.
  static T of<T extends ChangeNotifier>(BuildContext context, {bool listen = true}) {
    final ChangeNotifierProvider<T>? provider = listen
        ? context.dependOnInheritedWidgetOfExactType<ChangeNotifierProvider<T>>()
        : context.getInheritedWidgetOfExactType<ChangeNotifierProvider<T>>();

    assert(provider != null, 'No ChangeNotifierProvider<$T> found above this widget.');
    return provider!.notifier!;
  }
}
