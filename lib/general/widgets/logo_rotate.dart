import 'dart:math';

import 'package:flutter/material.dart';

class VerticalAxisRotatingImage extends StatefulWidget {
  final String imagePath;
  final double width;
  final double height;
  final Duration duration;

  const VerticalAxisRotatingImage({
    super.key,
    required this.imagePath,
    this.width = 200,
    this.height = 200,
    this.duration = const Duration(seconds: 1),
  });

  @override
  _VerticalAxisRotatingImageState createState() =>
      _VerticalAxisRotatingImageState();
}

class _VerticalAxisRotatingImageState extends State<VerticalAxisRotatingImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);

    // Reverse and repeat the animation
    _animation =
        Tween<double>(begin: 0, end: pi).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        )..addStatusListener((status) {
          if (status == AnimationStatus.completed) {
            _controller.reverse();
          } else if (status == AnimationStatus.dismissed) {
            _controller.forward();
          }
        });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()..rotateY(_animation.value),
          child: child,
        );
      },
      child: Image.asset(
        widget.imagePath,
        width: widget.width,
        height: widget.height,
      ),
    );
  }
}
