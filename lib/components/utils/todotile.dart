import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo/components/utils/glasscontainer.dart';

class Todotile extends StatefulWidget {
  final String task;
  final bool? isCompleted;
  final void Function()? delete;
  final void Function(bool?)? onChanged;

  Todotile({
    super.key,
    required this.task,
    required this.isCompleted,
    required this.onChanged,
    required this.delete,
  });

  @override
  State<Todotile> createState() => _TodotileState();
}

class _TodotileState extends State<Todotile> {
  @override
  Widget build(BuildContext context) {
    return Glasscontainer(
      radius: 10,
      content: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // LEFT SIDE (checkbox + text)
          Expanded(
            child: Row(
              children: [
                Checkbox(
                  value: widget.isCompleted,
                  onChanged: widget.onChanged,
                  checkColor: const Color.fromRGBO(255, 255, 255, 0.9),
                ),

                Expanded(
                  child: Text(
                    widget.task,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      color: widget.isCompleted!
                          ? const Color.fromRGBO(0, 0, 0, 1)
                          : const Color.fromRGBO(255, 255, 255, 0.9),
                      fontSize: 20,
                      fontWeight: FontWeight.w300,
                      decoration: widget.isCompleted!
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // DELETE BUTTON
          GestureDetector(
            onTap: widget.delete,
            child: Glasscontainer(
              radius: 10,
              content: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Icon(
                  Icons.delete,
                  size: 30,
                  color: const Color.fromRGBO(255, 255, 255, 0.9),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
