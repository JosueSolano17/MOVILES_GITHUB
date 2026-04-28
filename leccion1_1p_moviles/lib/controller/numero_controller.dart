import '../model/numero_model.dart';

class NumeroController {
  String procesarNumeros(List<String> datos) {
    final resultado = NumeroModel.analizarNumeros(datos);

    if (resultado.containsKey("mensaje")) {
      return resultado["mensaje"];
    }

    return "Menores que 15: ${resultado["menores15"]}\n"
        "Mayores que 50: ${resultado["mayores50"]}\n"
        "Entre 25 y 45: ${resultado["entre25y45"]}\n"
        "Promedio: ${resultado["promedio"]}";
  }
}