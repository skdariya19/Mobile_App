import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class RocketAnimationOverlay extends StatefulWidget {
  final VoidCallback onComplete;

  const RocketAnimationOverlay({Key? key, required this.onComplete}) : super(key: key);

  @override
  _RocketAnimationOverlayState createState() => _RocketAnimationOverlayState();
}

class _RocketAnimationOverlayState extends State<RocketAnimationOverlay> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black54,
      child: Center(
        child: Lottie.asset(
          'assets/animations/rocket_launch.json',
          controller: _controller,
          onLoaded: (composition) {
            _controller
              ..duration = composition.duration
              ..forward().then((_) => widget.onComplete());
          },
        ),
      ),
    );
  }
}
