import 'diccionarioempleado.dart';

class AgenteGuardado {
  static String procesarYGuardar(String nombre, String puesto, String salario) {
    if (nombre.isEmpty || puesto.isEmpty || salario.isEmpty) {
      return "Todos los campos son obligatorios";
    }
    double? sal = double.tryParse(salario);
    if (sal == null) return "El salario debe ser un número";

    GestorEmpleados.guardarEmpleado(nombre, puesto, sal);
    return "Empleado guardado exitosamente";
  }
}