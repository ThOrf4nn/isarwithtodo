import 'package:flutter/material.dart';

class InformDialog extends StatelessWidget {
  const InformDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(25)
      ),
    );
  }
}