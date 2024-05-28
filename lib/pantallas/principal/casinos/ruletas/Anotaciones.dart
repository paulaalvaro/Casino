import 'dart:async';
import 'package:casino/pantallas/principal/casinos/ruletas/tacticas.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';


extension ColorExtension on Color {
  Color darken([double amount = .1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }
}

class Anotaciones extends StatefulWidget {
  const Anotaciones({Key? key}) : super(key: key);

  @override
  _AnotacionesState createState() => _AnotacionesState();
}

class _AnotacionesState extends State<Anotaciones> with SingleTickerProviderStateMixin {
  final TextEditingController _numeroController = TextEditingController();
  final Map<int, int> _frecuenciaNumeros = {};
  final Map<int, double> _porcentajeNumeros = {};
  int _totalNumerosIngresados = 0;
  List<int> _numerosMasFrecuentes = [];

  late AnimationController _animationController;
  late Animation<double> _animation;

  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _animation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );

    _animations = List<Animation<double>>.filled(37, AlwaysStoppedAnimation(1.0), growable: false);

    // Inicializar _frecuenciaNumeros con valores de 1 para todos los números del 0 al 36
    for (int i = 0; i <= 36; i++) {
      _frecuenciaNumeros[i] = 1;
    }

    // Inicializar _totalNumerosIngresados con 37 (uno por cada número del 0 al 36)
    _totalNumerosIngresados = 37;

    // Calcular los porcentajes iniciales
    _frecuenciaNumeros.forEach((key, value) {
      _porcentajeNumeros[key] = (value / _totalNumerosIngresados) * 100;
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

double _calcularPorcentajeNegro() {
  int totalNumerosNegros = 0;
  for (int i = 1; i <= 36; i++) {
    if (_esNumeroNegro(i)) {
      totalNumerosNegros += _frecuenciaNumeros[i] ?? 0;
    }
  }
  return (totalNumerosNegros / _totalNumerosIngresados) * 100;
}

double _calcularPorcentajeRojo() {
  int totalNumerosRojos = 0;
  for (int i = 1; i <= 36; i++) {
    if (_esNumeroRojo(i)) {
      totalNumerosRojos += _frecuenciaNumeros[i] ?? 0;
    }
  }
  return (totalNumerosRojos / _totalNumerosIngresados) * 100;
}

double _calcularPorcentajePar() {
  int totalNumerosPares = 0;
  for (int i = 1; i <= 36; i++) {
    if (_esNumeroPar(i)) {
      totalNumerosPares += _frecuenciaNumeros[i] ?? 0;
    }
  }
  return (totalNumerosPares / _totalNumerosIngresados) * 100;
}

double _calcularPorcentajeImpar() {
  int totalNumerosImpares = 0;
  for (int i = 1; i <= 36; i++) {
    if (_esNumeroImpar(i)) {
      totalNumerosImpares += _frecuenciaNumeros[i] ?? 0;
    }
  }
  return (totalNumerosImpares / _totalNumerosIngresados) * 100;
}

double _calcularPorcentajeDocena(int inicio, int fin) {
  int totalNumerosDocena = 0;
  for (int i = inicio; i <= fin; i++) {
    totalNumerosDocena += _frecuenciaNumeros[i] ?? 0;
  }
  return (totalNumerosDocena / _totalNumerosIngresados) * 100;
}

double _calcularPorcentajeColumna(int columna) {
  int totalNumerosColumna = 0;
  for (int i = columna; i <= 36; i += 3) {
    totalNumerosColumna += _frecuenciaNumeros[i] ?? 0;
  }
  return (totalNumerosColumna / _totalNumerosIngresados) * 100;
}

double _calcularPorcentajeFalta() {
  int totalNumerosFalta = 0;
  for (int i = 1; i <= 18; i++) {
    totalNumerosFalta += _frecuenciaNumeros[i] ?? 0;
  }
  return (totalNumerosFalta / _totalNumerosIngresados) * 100;
}

double _calcularPorcentajePasa() {
  int totalNumerosPasa = 0;
  for (int i = 19; i <= 36; i++) {
    totalNumerosPasa += _frecuenciaNumeros[i] ?? 0;
  }
  return (totalNumerosPasa / _totalNumerosIngresados) * 100;
}

bool _esNumeroNegro(int numero) {
  List<int> numerosNegros = [2, 4, 6, 8, 10, 11, 13, 15, 17, 20, 22, 24, 26, 28, 29, 31, 33, 35];
  return numerosNegros.contains(numero);
}

bool _esNumeroRojo(int numero) {
  return !_esNumeroNegro(numero);
}

bool _esNumeroPar(int numero) {
  return numero % 2 == 0;
}

bool _esNumeroImpar(int numero) {
  return !_esNumeroPar(numero);
}




void _guardarNumeroPorMensaje(String numeros) {
  List<String> numerosSeparados = numeros.split(',');

  for (String numero in numerosSeparados) {
    int? numeroIntroducido = int.tryParse(numero.trim());
    if (numeroIntroducido != null && numeroIntroducido >= 0 && numeroIntroducido <= 36) {
      _guardarNumero(numeros: numeroIntroducido.toString());
    } else {
      Fluttertoast.showToast(
        msg: 'Alguno de los números introducidos no es válido o está fuera del rango (0-36)',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
  }
  _numeroController.text = ''; // Establecer el texto del controlador en cadena vacía
}
Color _getColorForNumber(int number) {
  if (number == 0) {
    return Colors.green; // Verde para el número 0
  } else if ([1, 3, 5, 7, 9, 12, 14, 16, 18, 19, 21, 23, 25, 27, 30, 32, 34, 36].contains(number)) {
    return Colors.red; // Rojo para los números impares hasta el 36
  } else {
    return Colors.black; // Negro para los números pares hasta el 35
  }
}

void _guardarNumero({String? numeros}) {
  if (numeros == null) {
    numeros = _numeroController.text;
  }

  // Dividir la cadena de números
  List<String> numerosSeparados = numeros.split(',');

  // Variable para almacenar el total de números ingresados
  int totalNumeros = _totalNumerosIngresados;

  // Actualizar la frecuencia de cada número
  for (String numeroString in numerosSeparados) {
    int? numero = int.tryParse(numeroString.trim());

    if (numero != null && numero >= 0 && numero <= 36) {
      setState(() {
        _frecuenciaNumeros.update(numero!, (value) => value + 1, ifAbsent: () => 1);
        totalNumeros += 1;
      });
    } else {
      Fluttertoast.showToast(
        msg: 'Alguno de los números no es válido o está fuera del rango (0-36)',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
  }

  // Actualizar los porcentajes de cada número
  setState(() {
    _totalNumerosIngresados = totalNumeros;

    _frecuenciaNumeros.forEach((key, value) {
      _porcentajeNumeros[key] = (value / _totalNumerosIngresados) * 100;
    });

    // Determinar el número que más ha salido
    _numerosMasFrecuentes = _obtenerNumerosMasFrecuentes(3);

    // Actualizar las animaciones solo si hay al menos 42 números ingresados
    if (_totalNumerosIngresados >= 42) {
      _animationController.repeat(reverse: true);
      for (int i = 0; i < 37; i++) {
        _animations[i] = _numerosMasFrecuentes.contains(i) ? _animation : AlwaysStoppedAnimation(1.0);
      }
    } else {
      // Si no hay al menos 42 números ingresados, detener las animaciones
      _animationController.stop();
      for (int i = 0; i < 37; i++) {
        _animations[i] = AlwaysStoppedAnimation(1.0);
      }
    }
  });
}

  List<int> _obtenerNumerosMasFrecuentes(int cantidad) {
    final sortedEntries = _frecuenciaNumeros.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sortedEntries.take(cantidad).map((entry) => entry.key).toList();
  }




@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('RULETA'),
    ),
    body: Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8.0),
          child: ListView(
            children: [
              const Text(
                'Introduce los números:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 5.0,
                  mainAxisSpacing: 5.0,
                  childAspectRatio: 1.7,
                ),
                itemCount: 37,
                itemBuilder: (context, index) {
                  final porcentaje = _porcentajeNumeros[index] ?? 0;
                  final color = porcentaje >= 2.77 ? Colors.green : Colors.red;

                  return AnimatedBuilder(
                    animation: _animations[index],
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _animations[index].value,
                        child: ElevatedButton(
                          onPressed: () => _guardarNumero(numeros: index.toString()),
                          style: ElevatedButton.styleFrom(
                            foregroundColor: color.darken(), backgroundColor: color.withOpacity(0.3),
                            side: BorderSide(color: Colors.black),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${index}',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: _getColorForNumber(index),
                                ),
                              ),
                              Text(
                                '${porcentaje.toStringAsFixed(2)}%',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: color.darken(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Estadísticas:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 3,
                childAspectRatio: 1.60, // Ajusta el aspecto de las celdas
                children: [
                  _buildStatItem('Rojo', _calcularPorcentajeRojo().toStringAsFixed(2)),
                  _buildStatItem('Negro', _calcularPorcentajeNegro().toStringAsFixed(2)),
                  _buildStatItem('Falta', _calcularPorcentajeFalta().toStringAsFixed(2)),
                  _buildStatItem('Par', _calcularPorcentajePar().toStringAsFixed(2)),
                  _buildStatItem('Impar', _calcularPorcentajeImpar().toStringAsFixed(2)),
                  _buildStatItem('Pase', _calcularPorcentajePasa().toStringAsFixed(2)),
                  _buildStatItem('1ª Docena', _calcularPorcentajeDocena(1, 12).toStringAsFixed(2)),
                  _buildStatItem('2ª Docena', _calcularPorcentajeDocena(13, 21).toStringAsFixed(2)),
                  _buildStatItem('3ª Docena', _calcularPorcentajeDocena(22, 36).toStringAsFixed(2)),
                  _buildStatItem('1ª Columna', _calcularPorcentajeColumna(1).toStringAsFixed(2)),
                  _buildStatItem('2ª Columna', _calcularPorcentajeColumna(2).toStringAsFixed(2)),
                  _buildStatItem('3ª Columna', _calcularPorcentajeColumna(3).toStringAsFixed(2)),
                ],
              ),
              const SizedBox(height: 80), // Espacio entre la tabla de estadísticas y el SizedBox
            ],
          ),
        ),
        Positioned(
          bottom: 16.0,
          right: 16.0,
          child: FloatingActionButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Introducir números'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Introducir uno a uno o introducir una lista separada por comas (por ejemplo: 1,2,3)'),
                  TextField(
                    controller: _numeroController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Introduce número',
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Cierra el diálogo sin guardar
                  },
                  child: const Text('Cancelar'),
                ),
                TextButton(
                  onPressed: () {
                    _guardarNumeroPorMensaje(_numeroController.text);
                    Navigator.of(context).pop();
                  },
                  child: const Text('Guardar'),
                ),
              ],
            );
          },
        );
      },
      child: const Icon(Icons.add),
       
    ),
        ),
        Positioned(
          bottom: 16.0,
          left: 16.0,
          child: ElevatedButton(
            onPressed: () {
                Navigator.push(
                  context,
                  // ignore: prefer_const_constructors
                  MaterialPageRoute(builder: (context) =>  Tacticas()),
                );
            },
            child: Text('Probar Tácticas'),
          ),
        ),
      ],
    ),
  );
}







}

Widget _buildStatItem(String title, String percentage) {
  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: Colors.black),
      borderRadius: BorderRadius.circular(5.0),
    ),
    margin: const EdgeInsets.all(4.0), // Ajuste para agregar espacio entre las estadísticas
    height: 40.0, // Altura fija de las celdas
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        Text(
          '$percentage%',
          textAlign: TextAlign.center,
        ),
      ],
    ),
  );
}