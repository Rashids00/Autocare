import 'package:flutter/material.dart';

class OutlinedActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final Color textColor;

  const OutlinedActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final words = label.trim().split(RegExp(r'\s+'));
    final displayLabel = (words.length == 2)
        ? '${words[0]}\n${words[1]}'
        : label;

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: textColor,
        side: BorderSide(color: textColor.withOpacity(0.15)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: EdgeInsets.zero, 
      ),
      child: SizedBox(
        height: 70, 
        width: double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,  
          children: [
            Icon(icon, size: 20, color: textColor),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                displayLabel,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
