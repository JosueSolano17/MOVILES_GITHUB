class NumeroModel {
  static Map<String, dynamic> analizarNumeros(List<String> datos) {
    if (datos.length != 100) {
      return {
        "mensaje": "Debe ingresar exactamente 100 números"
      };
    }

    int menores15 = 0;
    int mayores50 = 0;
    int entre25y45 = 0;
    int suma = 0;

    for (String valor in datos) {
      if (valor.isEmpty) {
        return {
          "mensaje": "Todos los campos deben estar completos"
        };
      }

      int? numero = int.tryParse(valor);

      if (numero == null || numero < 0) {
        return {
          "mensaje": "Ingrese solo números naturales válidos"
        };
      }

      if (numero < 15) {
        menores15++;
      }

      if (numero > 50) {
        mayores50++;
      }

      if (numero >= 25 && numero <= 45) {
        entre25y45++;
      }

      suma += numero;
    }

    double promedio = suma / 100;

    return {
      "menores15": menores15,
      "mayores50": mayores50,
      "entre25y45": entre25y45,
      "promedio": promedio.toStringAsFixed(2),
    };
  }
}