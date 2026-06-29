import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:hassontest/Const/const.dart';

// ignore: must_be_immutable
class CustomLoadingIndicator extends StatelessWidget {
  CustomLoadingIndicator({super.key, required this.load});
  bool load;
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: load,
      child: Stack(
        children: [
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 1.0,
                sigmaY: 1.0,
              ), // Adjust the blur intensity
              child: Container(
                color: Colors.black.withValues(
                  alpha: 0.2,
                ), // Optional: Add a semi-transparent overlay
              ),
            ),
          ),
          SpinKitWave(
            itemBuilder: (BuildContext context, int index) {
              return DecoratedBox(decoration: BoxDecoration(color: constColor));
            },
          ),
        ],
      ),
    );
  }
}
