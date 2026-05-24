import 'dart:async';
import 'package:flutter/material.dart';

class SlideshowBackground extends StatefulWidget {
  const SlideshowBackground({super.key});

  @override
  State<SlideshowBackground> createState() => _SlideshowBackgroundState();
}

class _SlideshowBackgroundState extends State<SlideshowBackground> {
  static const _photos = [
    'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=1400&fit=crop&q=80',
    'https://images.unsplash.com/photo-1571260899304-425eee4c7efc?w=1400&fit=crop&q=80',
    'https://images.unsplash.com/photo-1531482615713-2afd69097998?w=1400&fit=crop&q=80',
    'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=1400&fit=crop&q=80',
    'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?w=1400&fit=crop&q=80',
  ];

  int _index = 0;
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (mounted) setState(() => _index = (_index + 1) % _photos.length);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 1500),
          child: Image.network(
            _photos[_index],
            key: ValueKey(_index),
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (_, __, ___) =>
                Container(color: const Color(0xFF1A1035)),
          ),
        ),
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xBB0D0820), Color(0xDD1A1035)],
            ),
          ),
        ),
      ],
    );
  }
}
