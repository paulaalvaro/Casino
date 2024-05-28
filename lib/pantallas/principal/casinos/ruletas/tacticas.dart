import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(MaterialApp(
    home: Tacticas(),
  ));
}

class Tacticas extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeRight,
      DeviceOrientation.landscapeLeft,
    ]);

    return Scaffold(
      appBar: AppBar(
        title: Text('Mesa de Ruleta'),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    for (int i = 1; i <= 14; i++)
                      _buildNumberButton(i.toString()),
                  ],
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    for (int i = 15; i <= 28; i++)
                      _buildNumberButton(i.toString()),
                  ],
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    for (int i = 29; i <= 42; i++)
                      _buildNumberButton(i.toString()),
                  ],
                ),
              ),
              SizedBox(height: 20.0),
              Text('Apuestas Externas'),
              SizedBox(height: 20.0),
              // Sección de apuestas externas
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildChip('Rojo'),
                        _buildChip('Negro'),
                        _buildChip('Par'),
                        _buildChip('Impar'),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildChip('1-12'),
                        _buildChip('13-24'),
                        _buildChip('25-36'),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildChip('Falta'),
                        _buildChip('Pase'),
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

  Widget _buildChip(String label) {
    return ElevatedButton(
      onPressed: () {
        // Función a ejecutar cuando se presiona el botón
        print('Apuesta a $label');
      },
      child: Text(label),
    );
  }

  Widget _buildNumberButton(String label) {
    return ElevatedButton(
  onPressed: () {
    // Función a ejecutar cuando se presiona el botón de número
    print('Apuesta al número $label');
  },
  child: Text(
    label,
    style: TextStyle(fontSize: 10), // Ajusta el tamaño del texto
  ),
  style: ButtonStyle(
    minimumSize: MaterialStateProperty.all(Size(50, 30)), // Tamaño mínimo y máximo del botón
  ),
);
  }
}
