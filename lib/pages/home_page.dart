import 'dart:io';

import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:intelligence/intelligence.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late AnimationController _controller;
  late AnimationController _elevacaoController;
  late Animation cartAnimation;
  late Animation elevacaoAnimation;

  @override
  void initState() {
    if (Platform.isIOS) {
      Intelligence().selectionsStream().listen((String data) {
        print('Siri chamada: $data');
      });
    }

    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _elevacaoController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _elevacaoController.forward();
    _elevacaoController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _elevacaoController.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _elevacaoController.forward();
      }
    });
    _controller.forward();
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _controller.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _controller.forward();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    cartAnimation = Tween(
      begin: height / 2,
      end: height / 2 - 25,
    ).animate(_controller);
    elevacaoAnimation = Tween(
      begin: 0.0,
      end: -math.pi / 5,
    ).animate(_elevacaoController);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/delivery.jpg', fit: BoxFit.cover),
          AnimatedBuilder(
            animation: cartAnimation,
            child: Icon(
              Icons.add_shopping_cart_outlined,
              size: 100,
              color: Colors.black,
            ),
            builder: (_, child) {
              return Positioned(
                top: cartAnimation.value,
                left: 0,
                right: 0,
                child: Transform.rotate(
                  angle: elevacaoAnimation.value,
                  child: child,
                ),
              );
            },
          ),
          Positioned(
            top: cartAnimation.value + 120,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.black.withValues(alpha: 0.4),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text(
                      'Carregando suas compras...',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontFamily: 'Circular',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
