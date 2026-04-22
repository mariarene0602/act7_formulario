import 'package:flutter/material.dart';
import 'diccionarioempleado.dart';

class VerEmpleados extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var lista = GestorEmpleados.datosempleado.values.toList();
    return Scaffold(
      appBar: AppBar(title: Text("Lista de Empleados")),
      body: ListView.builder(
        itemCount: lista.length,
        itemBuilder: (context, index) => Card(
          child: ListTile(
            title: Text(lista[index].nombre),
            subtitle: Text("${lista[index].puesto} - \$${lista[index].salario}"),
            leading: CircleAvatar(child: Text("${lista[index].id}")),
          ),
        ),
      ),
    );
  }
}