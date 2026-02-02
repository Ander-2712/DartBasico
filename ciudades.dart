/*Programa para almacenar ciudades en una lista */
import './utilidades.dart' as util;

void main() {
  //Definir variables
  List<String> ciudades = [];
  List<String> avisos = [
    'Primera',
    'Segunda',
    'Tercera',
    'Cuarta',
    'Quinta',
    'Sexta',
  ];
  String ciudad = '';
  const int nroCiudades = 6;

  util.encabezado('Ingreso de ciudades', 46);
  for (var i = 0; i < nroCiudades; i++) {
    ciudad = util.leerTexto('Ingresa ${avisos[i]} ciudad', 'ciudad');
    ciudades.add(ciudad);
  }

  verCiudades(ciudades, 'mostrar ciudades', 46);

  ciudades.sort();
  verCiudades(ciudades, 'Ciudades Ordenadas Ascendente', 46);

  ciudades.sort((a, b) => b.compareTo(a));
  verCiudades(ciudades, 'Ciudades Ordenadas Descendente', 46);
}

void verCiudades(List<String> ciudades, String titulo, int largo) {
  util.encabezado(titulo, largo);
  ciudades.forEach((ciudad) => print('La ciudad es ${ciudad.toUpperCase()}'));
}