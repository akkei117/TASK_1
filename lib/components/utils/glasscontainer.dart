import 'dart:ui';
import 'package:flutter/material.dart';

class Glasscontainer extends StatefulWidget {
  Widget content;
  double? radius;
  double? height;

  Glasscontainer({
    super.key,
    required this.content,
    this.radius,
    this.height,
  });

  @override
  State<Glasscontainer> createState() => _GlasscontainerState();
}

class _GlasscontainerState extends State<Glasscontainer> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: BackdropFilter(
        filter: ImageFilter.blur(),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(widget.radius ?? 20),
          child: Container(
            height: widget.height,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.radius ?? 20),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.fromRGBO(255, 255, 255, 0.08),
                  Color.fromRGBO(255, 255, 255, 0.02),
                ],
              ),
              border: Border.all(
                color: Color.fromRGBO(255, 255, 255, 0.15),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color.fromRGBO(0, 0, 0, 0.25),
                  blurRadius: 20,
                  spreadRadius: 2,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: widget.content,
          ),
        ),
      ),
    );
  }
}
