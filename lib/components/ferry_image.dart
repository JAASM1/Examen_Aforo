import 'package:flutter/material.dart';

class FerryImage extends StatelessWidget {
  const FerryImage({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.0),
      child: Image.network(
        'https://aquaworld.com.mx/uploads/0000/1/2023/07/10/1280x720-0000s-0000-layer-138-min.jpg',
        height: 200,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 200,
            width: double.infinity,
            color: Colors.grey[300],
            alignment: Alignment.center,
            child: const Text('No se pudo cargar la imagen', style: TextStyle(color: Colors.grey)),
          );
        },
      ),
    );
  }
}