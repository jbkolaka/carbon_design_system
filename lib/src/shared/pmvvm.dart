import 'package:flutter/widgets.dart';

/// A small inherited value provider used by Carbon components.
class Provider<T> extends InheritedWidget {
  const Provider.value({super.key, required this.value, required super.child});

  final T value;

  @override
  bool updateShouldNotify(Provider<T> oldWidget) => value != oldWidget.value;
}

/// Looks up a typed value installed by [Provider].
extension ProviderLookup on BuildContext {
  T fetch<T>() {
    final provider = dependOnInheritedWidgetOfExactType<Provider<T>>();
    assert(provider != null, 'No Provider<$T> found above this context.');
    return provider!.value;
  }
}

/// State mixin that invokes [didInitState] once dependencies are available.
mixin AfterInitMixin<T extends StatefulWidget> on State<T> {
  bool _didInitialize = false;

  void didInitState();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didInitialize) {
      _didInitialize = true;
      didInitState();
    }
  }
}
