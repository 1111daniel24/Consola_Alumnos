import 'dart:io';

void main() {
  mostrarMenu();
}

void mostrarMenu() {
  int opcion = -1;
  while (opcion != 0) {
    print("Menú de Principal");
    print("1 => Ingresar Datos");
    print("2 => Reporte Alumnos");
    print("3 => Promedio General");
    print("0 => Salir");
    stdout.write("Seleccione una opción: ");
    opcion = int.parse(stdin.readLineSync().toString());
    switch (opcion) {
      case 1:
        ingresarDatos();
      case 2:
        reporteAlumnos();
      case 3:
        promedioGeneral();
      case 0:
        print("Cerrando la aplicación");
        break;
      default:
        print("Opción no válida");
    }
  }
}

List<Map<String, dynamic>> listado = [];

void ingresarDatos() {
  String nombreAlumno;
  double promedioGeneral;
  String respuesta;
  do {
    stdout.write("Ingrese el nombre del alumno: ");
    nombreAlumno = stdin.readLineSync().toString();
    stdout.write("Ingrese el promedio: ");
    promedioGeneral = double.parse(stdin.readLineSync().toString());
    listado.add({'nombre': nombreAlumno, 'promedio': promedioGeneral});
    stdout.writeln("¿Desea agregar otro alumno?");
    respuesta = stdin.readLineSync().toString();
  } while (respuesta.toUpperCase() == "S");

  print("Alumno: " + nombreAlumno);
  print("Promedio: " + promedioGeneral.toString());
}

void reporteAlumnos() {
  print('--- Reporte de Alumnos ---');
  for (var alumno in listado) {
    print('Alumno: ${alumno['nombre']}');
    print('Promedio: ${alumno['promedio']}');
    String condicion = alumno['promedio'] >= 12.5 ? 'Aprobado' : 'Desaprobado';
    print('Condición: $condicion');
    print('----------------------');
  }
}

void promedioGeneral() {
  if (listado.isEmpty) {
    print('No hay alumnos registrados.');
    return;
  }
  double suma = 0;
  for (var alumno in listado) {
    suma += alumno['promedio'];
  }
  double promedio = suma / listado.length;
  print('El promedio general de los alumnos es: ${promedio.toStringAsFixed(2)}');
}