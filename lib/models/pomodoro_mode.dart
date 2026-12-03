import 'package:flutter/material.dart';

enum PomodoroMode { focus, shortBreak, longBreak }

extension PomodoroModeData on PomodoroMode {
  String get label {
    switch (this) {
      case PomodoroMode.focus:
        return 'Foco';
      case PomodoroMode.shortBreak:
        return 'Pausa curta';
      case PomodoroMode.longBreak:
        return 'Pausa longa';
    }
  }

  int get minutes {
    switch (this) {
      case PomodoroMode.focus:
        return 25;
      case PomodoroMode.shortBreak:
        return 5;
      case PomodoroMode.longBreak:
        return 15;
    }
  }

  Color get color {
    switch (this) {
      case PomodoroMode.focus:
        return const Color(0xFFEF6A73);
      case PomodoroMode.shortBreak:
        return const Color(0xFF58B89A);
      case PomodoroMode.longBreak:
        return const Color(0xFF5A8FD7);
    }
  }
}
