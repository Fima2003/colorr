import 'package:colorr/blocs/color_cubit/color_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

/// Main screen widget displaying the color and a button to get a random color.
class MainScreen extends StatefulWidget {
  /// Constructor for MainScreen.
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with TickerProviderStateMixin {
  List<AnimationController> _controllers = [];
  List<Animation<double>?> _animations = [];

  List<double> _currentHSL = [];
  Color _textColor = Colors.white;
  final int _amountOfAnimations = 3;
  final double _luminanceThreshold = 0.5;

  @override
  void initState() {
    super.initState();

    final initial = context.read<ColorCubit>().state;
    _currentHSL = [initial.hue, initial.saturation, initial.lightness];

    _controllers = List.generate(
      _amountOfAnimations,
      (_) => AnimationController(
        vsync: this,
        duration: const Duration(seconds: 1),
      ),
    );

    _animations = List<Animation<double>?>.filled(_amountOfAnimations, null);

    _textColor = _computeTextColorFromHsl(
      initial.hue,
      initial.saturation,
      initial.lightness,
    );
  }

  // multiple Listenables into one so AnimatedBuilder
  // can listen to them with a single subscription.
  Listenable _combineListenables(List<Listenable> listenables) =>
      _CombinedListenable(listenables);

  Future<void> _runSequentialAnimation(ColorState target) async {
    // stop and reset all controllers
    for (final c in _controllers) {
      c.stop();
      c.reset();
    }

    final targets = [target.hue, target.saturation, target.lightness];

    // animate each component in order
    for (var i = 0; i < _amountOfAnimations; i++) {
      _animations[i] = Tween<double>(begin: _currentHSL[i], end: targets[i])
          .animate(
            CurvedAnimation(parent: _controllers[i], curve: Curves.easeInOut),
          );
      await _controllers[i].forward();
      _currentHSL[i] = targets[i];
    }

    // clear animations
    for (var i = 0; i < _amountOfAnimations; i++) {
      _animations[i] = null;
    }
    setState(() {
      // update text color only after the full HSL sequence completed.
      _textColor = _computeTextColorFromHsl(
        _currentHSL.first,
        _currentHSL[1],
        _currentHSL[2],
      );
    });
  }

  Color _computeTextColorFromHsl(double h, double s, double l) {
    final color = HSLColor.fromAHSL(
      1.0,
      h,
      s.clamp(0.0, 1.0),
      l.clamp(0.0, 1.0),
    ).toColor();

    return color.computeLuminance() > _luminanceThreshold
        ? Colors.black
        : Colors.white;
  }

  Color _getCurrentColor() {
    final hue = _animations.first?.value ?? _currentHSL.first;
    final sat = _animations[1]?.value ?? _currentHSL[1];
    final light = _animations[2]?.value ?? _currentHSL[2];

    return HSLColor.fromAHSL(
      1.0,
      hue,
      sat.clamp(0.0, 1.0),
      light.clamp(0.0, 1.0),
    ).toColor();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ColorCubit, ColorState>(
      listener: (_, state) => _runSequentialAnimation(state),
      child: Builder(
        builder: (context) {
          final body = GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => context.read<ColorCubit>().getRandomColor(),
            child: Center(
              child: Text(
                'Hey there',
                style: GoogleFonts.oi(
                  fontSize: 36,
                  letterSpacing: 2.5,
                  color: _textColor,
                ),
              ),
            ),
          );

          final combined = _combineListenables(_controllers);

          return AnimatedBuilder(
            animation: combined,
            child: body,
            builder: (_, child) {
              return Scaffold(backgroundColor: _getCurrentColor(), body: child);
            },
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }
}

class _CombinedListenable implements Listenable {
  final List<Listenable> _sources;
  _CombinedListenable(this._sources);

  @override
  void addListener(VoidCallback listener) {
    for (final s in _sources) {
      s.addListener(listener);
    }
  }

  @override
  void removeListener(VoidCallback listener) {
    for (final s in _sources) {
      s.removeListener(listener);
    }
  }
}
