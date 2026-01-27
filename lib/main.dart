import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'widgets/buttons.dart'; // Ruta a tus botones
import 'recharge_screen.dart'; // Ruta a tu pantalla de recarga

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EFY Finance',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
        colorScheme: ColorScheme.dark(
          primary: Colors.deepPurple,
          surface: Colors.black,
        ),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Extendemos el body para que la imagen llegue hasta arriba del todo
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // 1. FONDO (TU IMAGEN image_1.png)
          // He quitado el "Positioned" pequeño para que la imagen llene toda la pantalla,
          // ya que es un fondo de galaxia.
          Container(
            height: double.infinity,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                // ¡Asegúrate de haber renombrado el archivo quitando el .jfif!
                image: AssetImage('assets/images/image_1.png'),
                fit: BoxFit
                    .cover, // Esto hace que la imagen llene todo sin deformarse
                alignment: Alignment.topCenter,
              ),
            ),
          ),

          // 2. CONTENIDO PRINCIPAL (Tu estructura original)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 10,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Botón Atrás
                  Align(
                    alignment: Alignment.topLeft,
                    child: BtnBack(
                      onClick: () {
                        print("Volver atrás");
                      },
                    ),
                  ),

                  const SizedBox(height: 40),

                  // LOGO
                  Column(
                    children: const [
                      // Si tienes logo en imagen, usa: Image.asset('assets/images/logo.png', width: 50)
                      Icon(Icons.bolt, size: 50, color: Colors.white),
                      Text(
                        "EFY",
                        style: TextStyle(
                          fontFamily: 'Arial',
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                        ),
                      ),
                      Text(
                        "FINANCE",
                        style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 4,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  // TÍTULO GRANDE
                  const Text(
                    "Regístrate en EFY\nFinance",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // TEXTO DESCRIPTIVO
                  Text(
                    "Protege tu capital, transfiere, gasta e invierte en dolares digitales desde cualquier parte del mundo sin limites ni complicaciones.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade400,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // BOTÓN CREAR CUENTA
                  BtnPrimary(
                    text: "Crear Cuenta",
                    onClick: () {
                      // Navegación a la pantalla de Recarga
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RechargeScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 30),

                  // SEPARADOR
                  Row(
                    children: [
                      Expanded(child: Divider(color: Colors.grey.shade800)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "O crea una cuenta con",
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Expanded(child: Divider(color: Colors.grey.shade800)),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // BOTONES REDES SOCIALES (CON TUS IMÁGENES)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      BtnSocial(
                        // Aquí va Google
                        imagePath: 'assets/images/image_2.png',
                        onClick: () {
                          print("Google Click");
                        },
                      ),
                      BtnSocial(
                        // Aquí va Windows
                        imagePath: 'assets/images/image_3.png',
                        onClick: () {
                          print("Windows Click");
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // FOOTER
                  GestureDetector(
                    onTap: () {
                      print("Ir a Iniciar Sesión");
                    },
                    child: RichText(
                      text: const TextSpan(
                        text: "¿Ya tienes una cuenta? ",
                        style: TextStyle(color: Colors.grey),
                        children: [
                          TextSpan(
                            text: "Iniciar Sesión",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
