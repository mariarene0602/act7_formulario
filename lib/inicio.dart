// inicio.dart
import 'package:flutter/material.dart';

class Inicio extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Antigravity HR")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/captura'), child: Text("Registrar Empleado")),
            SizedBox(height: 10),
            ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/ver'), child: Text("Ver Empleados")),
          ],
        ),
      ),
    );
  }
}