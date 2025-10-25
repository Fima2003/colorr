import 'package:colorr/utils/get_random.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'color_state.dart';

// Please, read README.md for justifying the use of Cubit in this project.

/// Cubit class to manage color state using HSL model.
class ColorCubit extends Cubit<ColorState> {
  /// Constructor initializing the ColorCubit with a default ColorState.
  ColorCubit() : super(const ColorState(0, 0, 0));

  /// Generates a new random hue, saturation and lightness,
  /// then emits a new ColorState.
  void getRandomColor() {
    final hue = getRandomDouble(max: 360);
    final saturation = getRandomDouble(max: 1);
    final lightness = getRandomDouble(max: 1);
    emit(ColorState(hue, saturation, lightness));
  }
}
