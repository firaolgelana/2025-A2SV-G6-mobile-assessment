import 'package:chat_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EcomComponent extends StatelessWidget {
  final double size;
  const EcomComponent({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      width: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.blueButtonColor, width: 2),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.white,
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Text(
        'ECOM',
        style: GoogleFonts.caveatBrush(
          color: AppColors.blueButtonColor,
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
