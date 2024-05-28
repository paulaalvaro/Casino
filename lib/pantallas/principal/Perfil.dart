import 'package:casino/main.dart';
import 'package:flutter/material.dart';

class Perfil extends StatefulWidget {
  const Perfil({Key? key}) : super(key: key);

  @override
  _PerfilState createState() => _PerfilState();
}

class _PerfilState extends State<Perfil> {



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil'),
      ),
      body: Column(
        children: [
          Card(
            child: ListTile(
              title: const Text('Nombre'),
              subtitle: Text(username),
              trailing: IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      TextEditingController controller = TextEditingController(text: username);
                      return AlertDialog(
                        title: const Text('Editar nombre de usuario'),
                        content: TextField(
                          controller: controller,
                          decoration: const InputDecoration(hintText: 'Introduce un nuevo nombre de usuario'),
                        ),
                        actions: <Widget>[
                          TextButton(
                            child: const Text('Cancelar'),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                          TextButton(
                            child: const Text('Guardar'),
                            onPressed: () {
                              setState(() {
                                username = controller.text;
                              });
                              Navigator.of(context).pop();
                            },
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
           Card(
            child: ListTile(
              title: const Text('Apellidos'),
              subtitle: Text(lastname),
              trailing: IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      TextEditingController controller = TextEditingController(text: lastname);
                      return AlertDialog(
                        title: const Text('Editar apellidos de usuario'),
                        content: TextField(
                          controller: controller,
                          decoration: const InputDecoration(hintText: 'Introduce los apellidos del usuario'),
                        ),
                        actions: <Widget>[
                          TextButton(
                            child: const Text('Cancelar'),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                          TextButton(
                            child: const Text('Guardar'),
                            onPressed: () {
                              setState(() {
                                lastname = controller.text;
                              });
                              Navigator.of(context).pop();
                            },
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
          Card(
            child: ListTile(
              title: const Text('Contraseña'),
              subtitle: Text(ocultarConAsteriscos(password)),
              trailing: IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      TextEditingController controller = TextEditingController(text: password);
                      return AlertDialog(
                        title: const Text('Editar contraseña'),
                        content: TextField(
                          controller: controller,
                          decoration: const InputDecoration(hintText: 'Introduce una nueva contraseña'),
                        ),
                        actions: <Widget>[
                          TextButton(
                            child: const Text('Cancelar'),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                          TextButton(
                            child: const Text('Guardar'),
                            onPressed: () {
                              setState(() {
                                password = controller.text;
                              });
                              Navigator.of(context).pop();
                            },
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String ocultarConAsteriscos(String texto) {
  int longitud = texto.length;
  String textoOculto = '*' * longitud;
  
  return textoOculto;
}
