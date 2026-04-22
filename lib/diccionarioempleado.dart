import 'claseempleado.dart';

class GestorEmpleados {
  static final Map<int, Empleado> datosempleado = {};
  static int _ultimoId = 1;

  static void guardarEmpleado(String nombre, String puesto, double salario) {
    int id = _ultimoId++;
    datosempleado[id] = Empleado(
      id: id,
      nombre: nombre,
      puesto: puesto,
      salario: salario,
    );
  }
}