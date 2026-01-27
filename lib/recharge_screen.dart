import 'package:flutter/material.dart';

class RechargeScreen extends StatefulWidget {
  const RechargeScreen({super.key});

  @override
  State<RechargeScreen> createState() => _RechargeScreenState();
}

class _RechargeScreenState extends State<RechargeScreen> {
  String _amount = "0"; // Valor inicial

  // Lógica para actualizar el monto al presionar teclas
  void _onKeyTap(String value) {
    setState(() {
      if (value == "." && _amount.contains(".")) return; // Evitar doble punto
      if (_amount == "0" && value != ".") {
        _amount = value;
      } else {
        _amount += value;
      }
    });
  }

  // Lógica para borrar
  void _onBackspace() {
    setState(() {
      if (_amount.length > 1) {
        _amount = _amount.substring(0, _amount.length - 1);
      } else {
        _amount = "0";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Cálculo simple del Fee (ejemplo: 1% + $3)
    double monto = double.tryParse(_amount) ?? 0;
    double fee = (monto * 0.01) + 3;
    double total = monto + fee;

    return Scaffold(
      backgroundColor: const Color(0xFF02020A), // Fondo negro/azulado oscuro
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white70),
          onPressed: () => Navigator.pop(context), // Volver atrás
        ),
        centerTitle: true,
        title: const Text(
          "Recargar",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          
          // Saldo disponible
          const Text(
            "Saldo: 7,000.00 USDT",
            style: TextStyle(
              color: Color(0xFF6C63FF), // Color morado/azul neón
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          
          const SizedBox(height: 10),

          // Monto gigante
          Text(
            "\$${_amount == "" ? "0" : _amount}",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 48,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // Límites Min/Max
          Text(
            "Min \$ 10.00 USD      Max \$ 9.999.00 USD",
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),

          const SizedBox(height: 30),

          // Tarjeta de detalles (Monto, Fee, Total)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF161622), // Gris oscuro azulado
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                _buildDetailRow("Monto", "\$ ${monto.toStringAsFixed(2)}"),
                const SizedBox(height: 10),
                _buildDetailRow("Fee", "1.00% + \$3"),
                const SizedBox(height: 10),
                const Divider(color: Colors.white10),
                const SizedBox(height: 10),
                _buildDetailRow("Total", "\$ ${total.toStringAsFixed(2)}"),
              ],
            ),
          ),

          const Spacer(),

          // Teclado Numérico
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              children: [
                _buildKeyRow(["1", "2", "3"]),
                const SizedBox(height: 20),
                _buildKeyRow(["4", "5", "6"]),
                const SizedBox(height: 20),
                _buildKeyRow(["7", "8", "9"]),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildKeyBtn(",", onTap: () => _onKeyTap(".")),
                    _buildKeyBtn("0", onTap: () => _onKeyTap("0")),
                    _buildBackspaceBtn(),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // Botón Inferior "Recargar"
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: ElevatedButton(
              onPressed: () {
                print("Recargando $total...");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2D2D3A), // Botón gris oscuro
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("Recargar", style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }

  // Widget auxiliar para filas de detalles
  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey.shade500)),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ],
    );
  }

  // Widget auxiliar para filas del teclado
  Widget _buildKeyRow(List<String> keys) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: keys.map((k) => _buildKeyBtn(k, onTap: () => _onKeyTap(k))).toList(),
    );
  }

  // Botón individual del teclado
  Widget _buildKeyBtn(String label, {required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: Container(
        width: 70,
        height: 70,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: Color(0xFF1E1E2C), // Fondo tecla
          shape: BoxShape.circle,
        ),
        child: Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }

  // Botón especial de borrar
  Widget _buildBackspaceBtn() {
    return InkWell(
      onTap: _onBackspace,
      borderRadius: BorderRadius.circular(40),
      child: Container(
        width: 70,
        height: 70,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: Color(0xFF1E1E2C),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.backspace_outlined, color: Colors.white, size: 24),
      ),
    );
  }
}