import 'package:casino/pantallas/login/registro.dart';
import 'package:casino/pantallas/principal/principal.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:casino/baseDeDatos/basededatos.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const Login());
}

class Login extends StatelessWidget {
  const Login({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primaryColor: Colors.red,
      ),
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final DatabaseHelper _dbHelper = DatabaseHelper();

  void _login() async {
    final user = _userController.text;
    final password = _passwordController.text;

    bool credencialesValidas = await _dbHelper.comprobarCredenciales(user, password);

    if (credencialesValidas) {
      // Guardar el ID del usuario en SharedPreferences
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int idUsuario = await _dbHelper.getIdUsuario(user); // Obtener el ID del usuario
      prefs.setInt('idUsuario', idUsuario);

      Navigator.pushReplacement( // Navegación a la página principal
        context,
        MaterialPageRoute(builder: (context) => const principal()),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Error'),
          content: const Text('Correo electrónico o contraseña incorrectos'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  void _register() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Registro()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.fromARGB(255, 210, 32, 32),
                Color.fromARGB(255, 244, 87, 43),
                Color.fromARGB(255, 55, 245, 49),
                Color.fromARGB(255, 38, 143, 44),
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 80),
              Image.asset('assets/ruleta1.png'), // Asegúrate de que la ruta de la imagen sea correcta
              const SizedBox(height: 15),
              const Text(
                'Analizer Roulette',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 30),
              Container(
                height: 500,
                width: 325,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 30),
                    
                    Container(
                      width: 250,
                      child: TextField(
                        controller: _userController,
                        decoration: const InputDecoration(
                          labelText: 'Correo Electrónico',
                          suffixIcon: Icon(
                            FontAwesomeIcons.envelope,
                            size: 17,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: 250,
                      child: TextField(
                        controller: _passwordController,
                        decoration: const InputDecoration(
                          labelText: 'Contraseña',
                          suffixIcon: Icon(
                            FontAwesomeIcons.eyeSlash,
                            size: 17,
                          ),
                        ),
                        obscureText: true, // Ocultar texto de contraseña
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.fromLTRB(20, 20, 40, 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '¿Olvidaste contraseña?',
                            style: TextStyle(
                              color: Color.fromARGB(255, 233, 13, 6),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    SizedBox(
                      width: 250, // Establece el ancho del botón de Iniciar Sesión
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent, // Establece el color de fondo del botón como transparente
                          elevation: 0, // Elimina la elevación del botón
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 48, 145, 53),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Center(
                            child: Text(
                              'Iniciar Sesión',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 40), // Añadido espacio entre los botones
                    const Text(
                      '¿No tienes una cuenta?',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: 250, // Establece el ancho del botón de Registrarse
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _register,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            color:Color.fromARGB(255, 209, 55, 55),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Center(
                            child: Text(
                              'Registrarse',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'o inicia sesión con',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: const [
                        Icon(
                          FontAwesomeIcons.facebookF,
                          color: Color.fromARGB(255, 233, 13, 6),
                        ),
                        Icon(
                          FontAwesomeIcons.twitch,
                          color: Color.fromARGB(255, 233, 13, 6),
                        ),
                        Icon(
                          FontAwesomeIcons.instagram,
                          color: Color.fromARGB(255, 233, 13, 6),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}