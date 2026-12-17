import 'package:escape_game_kit/escape_game_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:voyage_a_valdort/game/game.dart';
import 'package:voyage_a_valdort/game/padlocks/equations_padlock.dart';
import 'package:voyage_a_valdort/game/padlocks/find_x_padlock.dart';
import 'package:voyage_a_valdort/game/padlocks/text_padlock.dart';
import 'package:voyage_a_valdort/game/padlocks/valid_object_padlock.dart';
import 'package:voyage_a_valdort/widgets/main_widget.dart';
import 'package:voyage_a_valdort/window_stub.dart'
    if (dart.library.io) 'package:voyage_a_valdort/window_io.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  adjustWindowSize();
  registerPadlocks();
  runApp(MainWidget(escapeGame: VoyageAValdortGame()));
}

void registerPadlocks() {
  PadlockDialogs.registerBuilderFor(EquationsPadlock, EquationsPadlockDialog.builder);
  PadlockDialogs.registerBuilderFor(FindXPadlock, FindXPadlockDialog.builder);
  PadlockDialogs.registerBuilderFor(TextPadlock, TextPadlockDialog.builder);
  PadlockDialogs.registerBuilderFor(ValidObjectPadlock, ValidObjectPadlockDialog.builder);
}
