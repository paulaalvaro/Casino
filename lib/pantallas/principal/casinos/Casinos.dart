import 'package:casino/baseDeDatos/basededatos.dart';
import 'package:casino/pantallas/principal/casinos/ruletas/Ruletas.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Casinos extends StatefulWidget {
  const Casinos({Key? key}) : super(key: key);

  @override
  _CasinosState createState() => _CasinosState();
}

class _CasinosState extends State<Casinos> {
  List<Widget> _iconButtons = [];
  final TextEditingController _textFieldController = TextEditingController();
  final DatabaseHelper _dbHelper = DatabaseHelper();

  @override
  void initState() {
    super.initState();
    _loadCasinos();
  }

  Future<void> _loadCasinos() async {
    final prefs = await SharedPreferences.getInstance();
    int idUsuario = prefs.getInt('idUsuario') ?? -1;

    if (idUsuario == -1) {
      Fluttertoast.showToast(
        msg: 'Usuario no encontrado',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      return;
    }

    List<Map<String, dynamic>> casinos = await _dbHelper.getCasinosByUserId(idUsuario);

    setState(() {
      _iconButtons = casinos.map((casino) {
        return IconButton(
          onPressed: () {
            // Navegar a HomeRuletas y pasar el ID del casino
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Ruletas.Ruletas(casinoId: casino['id']),
              ),
            );
          },
          icon: Column(
            children: [
              Image.asset(
                'assets/casino.png',
                width: 100,
                height: 100,
              ),
              const SizedBox(height: 5),
              Text(casino['nombre']),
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
        title: const Text('Casinos'),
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
                title: const Text('Nombre casino'),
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

  void _addIconButton(String nombre) async {
    final prefs = await SharedPreferences.getInstance();
    int idUsuario = prefs.getInt('idUsuario') ?? -1;

    if (idUsuario == -1) {
      Fluttertoast.showToast(
        msg: 'Usuario no encontrado',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      return;
    }

    final casinoExists = await _dbHelper.checkIfCasinoExists(nombre, idUsuario);

    if (casinoExists) {
      Fluttertoast.showToast(
        msg: 'Ya tienes un casino con este nombre',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      return;
    }

    // Insertar el nuevo casino en la base de datos
    await _dbHelper.insertCasino({'id_usuario': idUsuario, 'nombre': nombre});

    // Recargar los casinos después de la inserción
    _loadCasinos();
  }
}
