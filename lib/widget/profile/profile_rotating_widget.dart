import 'package:flutter/material.dart';
import '../../common_functions/common_imports.dart';

class NRotatingProfileIcon extends StatelessWidget {
  const NRotatingProfileIcon({
    super.key,
    required this.url,
  });

  final String url;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      height: 60,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              gradient: LinearGradient(
                colors: [Colors.grey.shade800, Colors.grey.shade700],
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: const Image(
                image: AssetImage(NImageName.nbfIcon),
                fit: BoxFit.cover,
              ),
            ),
          )
        ],
      ),
    );
  }
}
