import 'dart:ui';
import 'package:flutter/material.dart';

Widget backButton(BuildContext context) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(20), 
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 18),
          onPressed: () => Navigator.of(context).pop(),
          splashRadius: 20,
        ),
      ),
    ),
  );
}
