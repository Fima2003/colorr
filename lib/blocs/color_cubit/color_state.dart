part of 'color_cubit.dart';

/// Class representing the state of the ColorCubit.
class ColorState extends Equatable {
  /// Hue value ranging from 0 to 360.0
  final double hue;

  /// Saturation value ranging from 0 to 1.0
  final double saturation;

  /// Lightness value ranging from 0 to 1.0
  final double lightness;

  /// Constructor for ColorState. Accepts:
  ///
  /// [hue]: Hue value (0-360.0)
  ///
  /// [saturation]: Saturation value (0-1.0)
  ///
  /// [lightness]: Lightness value (0-1.0)
  const ColorState(this.hue, this.saturation, this.lightness)
    : assert(hue >= 0 && hue <= 360.0, 'Hue must be between 0 and 360.0'),
      assert(
        saturation >= 0 && saturation <= 1.0,
        'Saturation must be between 0 and 1.0',
      ),
      assert(
        lightness >= 0 && lightness <= 1.0,
        'Lightness must be between 0 and 1.0',
      );
  
  @override
  List<Object?> get props => [hue, saturation, lightness];
}
