import 'package:casino/baseDeDatos/basededatos.dart';
import 'package:casino/main.dart';
import 'package:casino/pantallas/login/login.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Registro extends StatefulWidget {
  @override
  _RegistroState createState() => _RegistroState();
}

class _RegistroState extends State<Registro> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _repeatPasswordController = TextEditingController(); // Nuevo controlador
  final TextEditingController _dateOfBirthController = TextEditingController();

  String _mensajeError = '';
  DateTime _selectedDate = DateTime.now();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime now = DateTime.now();
    final DateTime minDate = DateTime(1900); // Año mínimo muy temprano
    final DateTime maxDate = now; // Última fecha permitida como la fecha actual

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: minDate,
      lastDate: maxDate,
    );

    if (pickedDate != null && pickedDate != _selectedDate) {
      setState(() {
        _selectedDate = pickedDate;
        _dateOfBirthController.text = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      });
    }
  }

void _register() async {
  final email = _emailController.text;
  final username = _usernameController.text;
  final password = _passwordController.text;
  final repeatPassword = _repeatPasswordController.text;
  final dateOfBirth = _dateOfBirthController.text;

  // Verificar si los campos están vacíos
  if (email.isEmpty || username.isEmpty || password.isEmpty || repeatPassword.isEmpty || dateOfBirth.isEmpty) {
    setState(() {
      _mensajeError = 'Todos los campos son obligatorios';
    });
    return;
  }

  // Verificar si las contraseñas coinciden
  if (password != repeatPassword) {
    setState(() {
      _mensajeError = 'Las contraseñas no coinciden';
    });
    return;
  }

  // Limpiar el mensaje de error
  setState(() {
    _mensajeError = ''; // Restablecer a una cadena vacía
  });

  // Verificar si el nombre de usuario ya existe en la base de datos
  DatabaseHelper dbHelper = DatabaseHelper();
  bool usernameExists = await dbHelper.checkIfUsernameExists(username);
  if (usernameExists) {
    setState(() {
      _mensajeError = 'El nombre de usuario ya está en uso';
    });
    return;
  }

  // Verificar si el correo electrónico ya existe en la base de datos
  bool emailExists = await dbHelper.checkIfEmailExists(email);
  if (emailExists) {
    setState(() {
      _mensajeError = 'El correo electrónico ya está en uso';
    });
    return;
  }

  // Crear un nuevo usuario con los datos proporcionados
  Map<String, dynamic> newUser = {
    'nombre': username,
    'email': email,
    'contraseña': password,
    'fecha_nacimiento': dateOfBirth,
  };

  // Insertar el nuevo usuario en la base de datos
  int userId = await dbHelper.insertUsuario(newUser);

  // Verificar si se insertó correctamente
  if (userId != -1) {
    // Si se insertó correctamente, navegar a la pantalla de inicio de sesión
    Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
  } else {
    // Si hubo un error al insertar, mostrar un mensaje de error
    setState(() {
      _mensajeError = 'Hubo un error al registrar el usuario';
    });
  }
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
                    const Text(
                      'Rellene todos los campos', // Texto que indica que se deben rellenar todos los campos
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold, // Negrita
                        color: Colors.black, // Negro
                      ),
                    ),
                    const SizedBox(height: 20), // Espacio entre el texto y el contenedor
                    Container(
                      width: 250,
                      child: TextField(
                        controller: _emailController,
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
                    Container(
                      width: 250,
                      child: TextField(
                        controller: _repeatPasswordController, // Cambiado aquí
                        decoration: const InputDecoration(
                          labelText: 'Repetir Contraseña',
                          suffixIcon: Icon(
                            FontAwesomeIcons.eyeSlash,
                            size: 17,
                          ),
                        ),
                        obscureText: true, // Ocultar texto de contraseña
                      ),
                    ),
                    Container(
                      width: 250,
                      child: TextFormField(
                        controller: _usernameController,
                        decoration: InputDecoration(
                          labelText: 'Nombre Usuario',
                          suffixIcon: Icon(
                            FontAwesomeIcons.user,
                            size: 17,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: 250,
                      child: TextFormField(
                        controller: _dateOfBirthController,
                        decoration: const InputDecoration(
                          labelText: 'Fecha de nacimiento',
                          suffixIcon: Icon(
                            FontAwesomeIcons.calendar,
                            size: 17,
                          ),
                        ),
                        readOnly: true,
                        onTap: () => _selectDate(context),
                      ),
                    ),
                    SizedBox(height: 40),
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
                    Text(
                      _mensajeError,
                      style: const TextStyle(color: Colors.red),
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
