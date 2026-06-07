import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class DogAnimationOverlay extends StatefulWidget {
  final VoidCallback onPauseForCategory;
  final VoidCallback onComplete;
  
  // This helps us resume the animation from the parent
  final Stream<bool>? resumeStream;

  const DogAnimationOverlay({
    Key? key, 
    required this.onPauseForCategory, 
    required this.onComplete,
    this.resumeStream,
  }) : super(key: key);

  @override
  _DogAnimationOverlayState createState() => _DogAnimationOverlayState();
}

class _DogAnimationOverlayState extends State<DogAnimationOverlay> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isPaused = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
    
    widget.resumeStream?.listen((shouldResume) {
      if (shouldResume && _isPaused) {
        _controller.forward().then((_) => widget.onComplete());
      }
    });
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
          'assets/animations/dog_catch.json',
          controller: _controller,
          onLoaded: (composition) {
            _controller.duration = composition.duration;
            // Play up to 50% and pause
            _controller.animateTo(0.5).then((_) {
              _isPaused = true;
              widget.onPauseForCategory();
            });
          },
        ),
      ),
    );
  }
}
