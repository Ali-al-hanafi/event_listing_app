import 'package:flutter_riverpod/flutter_riverpod.dart';

final passwordVisibilityProvider = NotifierProvider<VisibilityNotifier, bool>(
  VisibilityNotifier.new,
);

final confirmPasswordVisibilityProvider =
    NotifierProvider<VisibilityNotifier, bool>(VisibilityNotifier.new);

class VisibilityNotifier extends Notifier<bool> {
  @override
  bool build() {
    return true;
  }

  void toggleVisibility() {
    state = !state;
  }
}
