import 'package:flutter/foundation.dart';
import 'package:reestruturando_projeto/controllers/change_state.dart';

@visibleForTesting
class ObservableCounter extends ChangeState {
  int count = 0;

  void increment() {
    count++;
    notifyCallback();
  }
}
