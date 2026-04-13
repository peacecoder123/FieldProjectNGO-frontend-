import 'package:flutter_riverpod/flutter_riverpod.dart';

class DismissedNotifsNotifier extends StateNotifier<Set<String>> {
  DismissedNotifsNotifier() : super({});

  void dismiss(String id) {
    state = {...state, id};
  }

  void dismissAll(Iterable<String> ids) {
    state = {...state, ...ids};
  }

  void clearCache() {
    state = {};
  }
}

final dismissedNotifsProvider =
    StateNotifierProvider<DismissedNotifsNotifier, Set<String>>((ref) {
  return DismissedNotifsNotifier();
});
