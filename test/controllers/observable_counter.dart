import 'package:reestruturando_projeto/controllers/change_state.dart';

class ObservableCounter extends ChangeState {
  int count = 0;

  void increment() {
    count++;
    notifyCallback();
  }
}
