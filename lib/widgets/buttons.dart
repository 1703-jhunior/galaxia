import 'package:flutter/material.dart';

// 1. Botón Principal ("Crear Cuenta")
class BtnPrimary extends StatelessWidget {
  final String text;
  final VoidCallback onClick;

  const BtnPrimary({super.key, required this.text, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        color: const Color(0xFF050510),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.deepPurple.shade700),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withOpacity(0.3),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onClick,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 24),
                Text(
                  text,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Icon(Icons.arrow_outward, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// 2. Botón Social (MODIFICADO PARA ACEPTAR TUS IMÁGENES)
class BtnSocial extends StatelessWidget {
  final String imagePath; // Cambiado para recibir la ruta de la imagen
  final VoidCallback onClick;

  const BtnSocial({super.key, required this.imagePath, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 60,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: IconButton(
        // Aquí carga tu imagen .png
        icon: Image.asset(
          imagePath,
          width: 28, // Tamaño del logo (Google/Windows)
          height: 28,
        ),
        onPressed: onClick,
      ),
    );
  }
}

// 3. Botón Atrás
class BtnBack extends StatelessWidget {
  final VoidCallback onClick;

  const BtnBack({super.key, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: onClick,
      ),
    );
  }
}
