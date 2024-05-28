import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:casino/baseDeDatos/basededatos.dart';
import 'package:casino/pantallas/principal/casinos/ruletas/Anotaciones.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Ruletas extends StatefulWidget {
  final int? casinoId;

  const Ruletas.Ruletas({Key? key, this.casinoId}) : super(key: key);

  @override
  _RuletasState createState() => _RuletasState();
}

class _RuletasState extends State<Ruletas> {
  List<Widget> _iconButtons = [];
  final TextEditingController _textFieldController = TextEditingController();
  final DatabaseHelper _dbHelper = DatabaseHelper();

  @override
  void initState() {
    super.initState();
    _loadRuletas();
  }

Future<void> _loadRuletas() async {
  final List<Map<String, dynamic>> ruletas = await _dbHelper.getRuletasByCasinoId(widget.casinoId!);

  setState(() {
    _iconButtons = ruletas.map((ruleta) {
      return IconButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Anotaciones()),
          );
        },
        icon: Column(
          children: [
            Image.asset(
              'assets/ruleta.png',
              width: 100,
              height: 100,
            ),
            const SizedBox(height: 5),
            Text(ruleta['nombre']),
          ],
        ),
      );
    }).toList();
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ruletas'),
      ),
      body: ListView.builder(
        itemCount: (_iconButtons.length / 3).ceil(),
        itemBuilder: (context, index) {
          int startIndex = index * 3;
          int endIndex = startIndex + 3;
          if (endIndex > _iconButtons.length) {
            endIndex = _iconButtons.length;
          }
          List<Widget> rowChildren = _iconButtons.sublist(startIndex, endIndex);
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: rowChildren,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text('Nombre ruleta'),
                content: TextField(
                  controller: _textFieldController,
                ),
                actions: <Widget>[
                  TextButton(
                    child: const Text('Cancelar'),
                    onPressed: () {
                      _textFieldController.clear();
                      Navigator.of(context).pop();
                    },
                  ),
                  TextButton(
                    child: const Text('Guardar'),
                    onPressed: () {
                      String text = _textFieldController.text;
                      _addIconButton(text);
                      _textFieldController.clear();
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

Future<void> _addIconButton(String nombre) async {
  final ruletaExists = await _dbHelper.checkIfRuletaExists(nombre, widget.casinoId!);

  if (ruletaExists) {
    Fluttertoast.showToast(
      msg: 'Ya tienes una ruleta con este nombre en este casino',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      fontSize: 16.0,
    );
    return;
  }

  // Insertar la nueva ruleta en la base de datos
  await _dbHelper.insertRuleta({'id_casino': widget.casinoId!, 'nombre': nombre});

  // Recargar las ruletas después de la inserción
  _loadRuletas();
}
}
