import 'package:casino/pantallas/principal/casinos/Casinos.dart';
import 'package:flutter/material.dart';
import 'package:casino/pantallas/login/login.dart';
import 'package:casino/pantallas/principal/Perfil.dart';

class principal extends StatefulWidget {
  const principal({Key? key}) : super(key: key);

  @override
  _principalState createState() => _principalState();
}

class _principalState extends State<principal> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú Principal'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 100.0, horizontal: 8.0),
        child: GridView.count(
          crossAxisCount: 2,
          children: [
            IconButton(
              icon: Image.asset(
                'assets/perfil.png',
                width: 100,
                height: 100,
              ), 
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Perfil()),
                );
              },
            ),
            IconButton(
              icon: Image.asset(
                'assets/ruleta.png',
                width: 100,
                height: 100,
              ), 
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Casinos()),
                );
              },
            ),
            IconButton(
              icon: Image.asset(
                'assets/ajuste.png',
                width: 100,
                height: 100,
              ),
              onPressed: () {
                // Función para ajustes
              },
            ),
            IconButton(
              icon: Image.asset(
                'assets/cerrar.png',
                width: 100,
                height: 100,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>  Login()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
