import 'package:flutter/material.dart';
import 'guardardatosdiccionario.dart';

class CapturaEmpleados extends StatefulWidget {
  @override
  _CapturaEmpleadosState createState() => _CapturaEmpleadosState();
}

class _CapturaEmpleadosState extends State<CapturaEmpleados> {
  final _nombreController = TextEditingController();
  final _puestoController = TextEditingController();
  final _salarioController = TextEditingController();

  void _guardar() {
    String mensaje = AgenteGuardado.procesarYGuardar(
        _nombreController.text, _puestoController.text, _salarioController.text);
    
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mensaje)));
    if (mensaje.contains("exitosamente")) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Nuevo Empleado")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _nombreController, decoration: InputDecoration(labelText: "Nombre")),
            TextField(controller: _puestoController, decoration: InputDecoration(labelText: "Puesto")),
            TextField(controller: _salarioController, decoration: InputDecoration(labelText: "Salario"), keyboardType: TextInputType.number),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _guardar, child: Text("Guardar Empleado"))
          ],
        ),
      ),
    );
  }
}