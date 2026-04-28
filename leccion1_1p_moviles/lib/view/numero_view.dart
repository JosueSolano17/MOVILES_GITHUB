import 'package:flutter/material.dart';
import '../controller/numero_controller.dart';

/// ATOMOS

class Label extends StatelessWidget {
  final String text;

  const Label(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class NumberField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;

  const NumberField({
    super.key,
    required this.controller,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: hint,
        border: OutlineInputBorder(),
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(text),
    );
  }
}

class ResultText extends StatelessWidget {
  final String text;

  const ResultText({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: 18),
      textAlign: TextAlign.center,
    );
  }
}

class NumeroCard extends StatefulWidget {
  const NumeroCard({super.key});

  @override
  State<NumeroCard> createState() => _NumeroCardState();
}

class _NumeroCardState extends State<NumeroCard> {
  final List<TextEditingController> controllers =
      List.generate(100, (_) => TextEditingController());
  String resultado = "";

  void calcular() {
    List<String> datos = controllers.map((c) => c.text).toList();
    final controller = NumeroController();
    setState(() {
      resultado = controller.procesarNumeros(datos);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(16),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Label("Ingrese 100 números naturales"),
            SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: controllers.length,
                itemBuilder: (context, index) {
                  return NumberField(
                    controller: controllers[index],
                    hint: "Número ${index + 1}",
                  );
                },
              ),
            ),
            SizedBox(height: 16),
            PrimaryButton(text: "Calcular", onPressed: calcular),
            SizedBox(height: 16),
            ResultText(text: resultado),
          ],
        ),
      ),
    );
  }
}

class NumeroView extends StatelessWidget {
  const NumeroView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculadora de Números"), backgroundColor: Colors.redAccent,),
      body: Center(child: NumeroCard()),
    );
  }
}