import 'package:flutter/widgets.dart';
import 'package:reestruturando_projeto/contracts/observable.dart';

class ObservableBuilder extends ListenableBuilder {
  const ObservableBuilder({super.key, required Observable observable, required super.builder, super.child}) : super(listenable: observable);
}
